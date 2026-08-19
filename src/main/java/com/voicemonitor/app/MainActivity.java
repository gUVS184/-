package com.voicemonitor.app;

import android.Manifest;
import android.content.pm.PackageManager;
import android.media.AudioFormat;
import android.media.AudioManager;
import android.media.AudioRecord;
import android.media.AudioTrack;
import android.media.MediaRecorder;
import android.os.Bundle;
import android.view.View;
import android.widget.Button;
import android.widget.TextView;
import android.widget.Toast;

import androidx.appcompat.app.AppCompatActivity;
import androidx.core.app.ActivityCompat;
import androidx.core.content.ContextCompat;

public class MainActivity extends AppCompatActivity {
    
    private static final int SAMPLE_RATE = 44100;
    private static final int CHANNEL_CONFIG = AudioFormat.CHANNEL_IN_MONO;
    private static final int AUDIO_FORMAT = AudioFormat.ENCODING_PCM_16BIT;
    private static final int REQUEST_RECORD_AUDIO_PERMISSION = 200;
    
    private AudioRecord audioRecord;
    private AudioTrack audioTrack;
    private Thread recordingThread;
    private boolean isRecording = false;
    
    private Button btnToggle;
    private TextView tvStatus;
    
    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_main);
        
        btnToggle = findViewById(R.id.btnToggle);
        tvStatus = findViewById(R.id.tvStatus);
        
        btnToggle.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                if (isRecording) {
                    stopMonitoring();
                } else {
                    if (checkPermission()) {
                        startMonitoring();
                    } else {
                        requestPermission();
                    }
                }
            }
        });
    }
    
    private boolean checkPermission() {
        return ContextCompat.checkSelfPermission(this, Manifest.permission.RECORD_AUDIO) 
                == PackageManager.PERMISSION_GRANTED;
    }
    
    private void requestPermission() {
        ActivityCompat.requestPermissions(this, 
                new String[]{Manifest.permission.RECORD_AUDIO}, 
                REQUEST_RECORD_AUDIO_PERMISSION);
    }
    
    @Override
    public void onRequestPermissionsResult(int requestCode, String[] permissions, int[] grantResults) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults);
        if (requestCode == REQUEST_RECORD_AUDIO_PERMISSION) {
            if (grantResults.length > 0 && grantResults[0] == PackageManager.PERMISSION_GRANTED) {
                startMonitoring();
            } else {
                Toast.makeText(this, "需要录音权限才能使用", Toast.LENGTH_SHORT).show();
            }
        }
    }
    
    private void startMonitoring() {
        int bufferSize = AudioRecord.getMinBufferSize(SAMPLE_RATE, CHANNEL_CONFIG, AUDIO_FORMAT);
        
        if (ActivityCompat.checkSelfPermission(this, Manifest.permission.RECORD_AUDIO) 
                != PackageManager.PERMISSION_GRANTED) {
            return;
        }
        
        audioRecord = new AudioRecord(MediaRecorder.AudioSource.MIC, 
                SAMPLE_RATE, CHANNEL_CONFIG, AUDIO_FORMAT, bufferSize);
        
        audioTrack = new AudioTrack(AudioManager.STREAM_MUSIC, 
                SAMPLE_RATE, 
                AudioFormat.CHANNEL_OUT_MONO, 
                AUDIO_FORMAT, 
                bufferSize, 
                AudioTrack.MODE_STREAM);
        
        audioRecord.startRecording();
        audioTrack.play();
        isRecording = true;
        
        recordingThread = new Thread(new Runnable() {
            @Override
            public void run() {
                byte[] buffer = new byte[bufferSize];
                while (isRecording) {
                    int read = audioRecord.read(buffer, 0, buffer.length);
                    if (read > 0) {
                        audioTrack.write(buffer, 0, read);
                    }
                }
            }
        });
        recordingThread.start();
        
        runOnUiThread(new Runnable() {
            @Override
            public void run() {
                btnToggle.setText("停止监听");
                tvStatus.setText("状态: 正在监听");
            }
        });
    }
    
    private void stopMonitoring() {
        isRecording = false;
        
        if (recordingThread != null) {
            try {
                recordingThread.join();
            } catch (InterruptedException e) {
                e.printStackTrace();
            }
        }
        
        if (audioRecord != null) {
            audioRecord.stop();
            audioRecord.release();
            audioRecord = null;
        }
        
        if (audioTrack != null) {
            audioTrack.stop();
            audioTrack.release();
            audioTrack = null;
        }
        
        runOnUiThread(new Runnable() {
            @Override
            public void run() {
                btnToggle.setText("开始监听");
                tvStatus.setText("状态: 已停止");
            }
        });
    }
    
    @Override
    protected void onDestroy() {
        super.onDestroy();
        if (isRecording) {
            stopMonitoring();
        }
    }
}
