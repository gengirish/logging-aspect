package com.example.config;

import org.aspectj.lang.ProceedingJoinPoint;
import org.aspectj.lang.Signature;
import org.junit.Before;
import org.junit.Test;
import org.mockito.Mockito;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.fail;
import static org.mockito.Mockito.times;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

public class LoggingAspectTest {

    private LoggingAspect combinedConfig;
    private ProceedingJoinPoint joinPoint;

    @Before
    public void setUp() {
        combinedConfig = new LoggingAspect();
        joinPoint = Mockito.mock(ProceedingJoinPoint.class);
    }

    @Test
    public void testLogExecutionTime() throws Throwable {
        when(joinPoint.proceed()).thenReturn("Test Result");
        Signature signature = Mockito.mock(Signature.class);
        when(signature.toString()).thenReturn("testMethod");
        when(joinPoint.getSignature()).thenReturn(signature);
        when(joinPoint.getArgs()).thenReturn(new Object[]{"arg1", "arg2"});

        Object result = combinedConfig.logExecutionTime(joinPoint);

        assertEquals("Test Result", result);
        verify(joinPoint, times(1)).proceed();
    }

    @Test
    public void testLogExecutionTimeWithException() throws Throwable {
        when(joinPoint.proceed()).thenThrow(new RuntimeException("Test Exception"));
        Signature signature = Mockito.mock(Signature.class);
        when(signature.toString()).thenReturn("testMethod");
        when(joinPoint.getSignature()).thenReturn(signature);
        when(joinPoint.getArgs()).thenReturn(new Object[]{"arg1", "arg2"});

        try {
            combinedConfig.logExecutionTime(joinPoint);
            fail("Exception not thrown");
        } catch (RuntimeException e) {
            assertEquals("Test Exception", e.getMessage());
        }
    }

    @Test
    public void testLogExecutionTimeMultipleCalls() throws Throwable {
        when(joinPoint.proceed()).thenReturn("Test Result");
        Signature signature = Mockito.mock(Signature.class);
        when(signature.toString()).thenReturn("testMethod");
        when(joinPoint.getSignature()).thenReturn(signature);
        when(joinPoint.getArgs()).thenReturn(new Object[]{"arg1", "arg2"});

        for (int i = 0; i < 3; i++) {
            Object result = combinedConfig.logExecutionTime(joinPoint);
            assertEquals("Test Result", result);
        }
        verify(joinPoint, times(3)).proceed();
    }
}
