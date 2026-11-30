import java.io.File;
import brut.androlib.smali.SmaliBuilder;
import com.android.tools.smali.dexlib2.Opcodes;
import com.android.tools.smali.dexlib2.writer.builder.DexBuilder;
import com.android.tools.smali.dexlib2.writer.io.FileDataStore;
public final class CredentialSmaliCheck {
    public static void main(String[] args) {
        DexBuilder dex = new DexBuilder(new Opcodes(26));
        if (!new SmaliBuilder(26).buildFile(new File(args[0]), dex)) throw new AssertionError("smali parse failed");
        dex.writeTo(new FileDataStore(new File(args[1])));
        System.out.println("PASS CookiesFetcher smali assembled to validation-only DEX");
    }
}
