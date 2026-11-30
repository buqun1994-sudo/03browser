package android.os;
import java.util.ArrayDeque;
public final class Handler {
    private static final ArrayDeque<Runnable> QUEUE = new ArrayDeque<Runnable>();
    public Handler(Looper looper) {}
    public boolean post(Runnable runnable) { QUEUE.add(runnable); return true; }
    public static void drain() { while (!QUEUE.isEmpty()) QUEUE.remove().run(); }
}
