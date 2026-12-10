Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920694;
	b=p+oqm1PNusmJXDk7hfR0kYh4VqTJRKqthKIpJor3HtIxWos3SVk8IgtT4dm13S+fbGMj
	 cKJne++39dKh97jljF1lcgZR6eCxEfzN/QyvnwcaOko2VXSr/e4Mtxb+riptAKpAqbn4Z
	 5joykYXl2SEBVe7OoCN/bHvQf6goJvD/Q2glaBNHrSSXHOtx+rR/eIWIsYfYVs66Zbu0X
	 ZfyrkES5Xu7QjBTcWvsRzgjO51e53d9NWQuai8JobLfs9BYdIK+CtnsqJYOzs/tgTk1ae
	 9OX40cv20Z3E2jQwNMlEAMmh0+ie6LeglvuduLYaBPncEVxAzduCCc6eTlEQ856CaWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920694;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=9bkiHzGyXzSou1p2Cjy6WgKqcKoBr+PPAPBDLzIuqo4=;
	b=Ewyh5fez6mXsRDKs8IxuoCo0r2CkVwBYE4vIn0ZNJU+rlMxVl7ZXakdTVzngCQdojGkj
	 anhVPxxMpckoetagOzLXLMKOK/r3wlQa8j4iyISjQt+0BPf/wc1iuATHNpzmckjBfKb58
	 dbzd/ZedH8DrIkNaTG3iT64KNTCU9LPtph3vzQLlYaj3o+FS8sQQdmhd12a03hyI1y9Um
	 kKv5eeTadKU2KODAQmedF1QiV+sAHmFSZj6nA10oHeIEfqlba6IvJvLSOm/7KZrW7M7Is
	 zbj7NVTlEvTgaTeLVgYJzB8iUvf5y2cHrPyWSDL4LEiJvV4+oGFFyE5FQ0lTMKjE5yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=nBp2ndYv;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 71458606A31A;
	Thu, 10 Dec 2026 16:38:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71458606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=nBp2ndYv
Received: by linux.microsoft.com (Postfix, from userid 1127)
	id 53D7F20B7167; Thu, 10 Dec 2026 08:38:10 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 53D7F20B7167
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796920690;
	bh=9bkiHzGyXzSou1p2Cjy6WgKqcKoBr+PPAPBDLzIuqo4=;
	h=From:To:Cc:Subject:Date:From;
	b=nBp2ndYvbdmzvlc8pVyh8FVPbi3i05g3AMHDNe1E/+Nl+V8iwKtY6pcRdbUYbYHKT
	 ocmFFuINxo/E5rTwp/ka6On7JVLVUudMw0+SqscakewpEQqwsQ9aeLCCpvkkG4g6Tl
	 fwR+Rs4y/RYMtj5J1VcHIKOuxN0bRihkx3PPagUE=
From: Saurabh Sengar <ssengar@linux.microsoft.com>
To: Eric Biggers <ebiggers@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>
Cc: linux-crypto@vger.kernel.org,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Luis Chamberlain <mcgrof@kernel.org>,
	Petr Pavlu <petr.pavlu@suse.com>,
	Daniel Gomez <da.gomez@kernel.org>,
	Sami Tolvanen <samitolvanen@google.com>,
	Aaron Tomlin <atomlin@atomlin.com>,
	linux-modules@vger.kernel.org,
	Peter Zijlstra <peterz@infradead.org>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-kernel@vger.kernel.org,
	ssengar@microsoft.com,
	srivatsa@csail.mit.edu,
	jloeser@linux.microsoft.com,
	Saurabh Sengar <ssengar@linux.microsoft.com>
Subject: [RFC PATCH] lib/crypto, lib/crc: Select optimized code before SMP bringup on x86
Date: Thu, 10 Dec 2026 08:38:07 -0800
Message-ID: <20261210163806.1246348-2-ssengar@linux.microsoft.com>
X-Mailer: git-send-email 2.43.7
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=11882; h=from:subject; bh=OmlKx4ajb2Vmdjnc3U6rgW5Haq+e7TNe2596CsqXF0Y=; b=owGbwMvMwCEWLbPt5a+0zmWMp9WSGLKlruZ/+XZCw0B06s3j71XuRmZPDJGe5Zam4fNduOTb1CBb d875HaUsDGIcDLJiiix9K7POdNT+Lw46NcsTZg4rE8gQBi5OAZjI60ZGhp7ESskJD9z/XU4JXc28eZ LS/d8nY3l3Hl56sETUaMJFoxSG/17fj+s8f2BYNT8mmFGlPmRF9Of/ssLOhkHr7oif2CovzgUA
X-Developer-Key: i=ssengar@linux.microsoft.com; a=openpgp; fpr=3F2932AC0DF7420672238910E09B0C5566708427
Content-Transfer-Encoding: 8bit

The CRC and crypto library initcalls enable static keys and update
static calls according to the CPU features. As subsys_initcall()s they
run after the secondary CPUs are up, and on x86 each of these updates
does up to three broadcast IPIs to synchronize all CPUs.

On a 640 vCPU Hyper-V guest (AMD EPYC 9965) that is about 170
broadcasts, and the library initcalls take about 250ms in total:

  sha256_mod_init()        41ms
  sha1_mod_init()          37ms
  sha512_mod_init()        35ms
  crc32_mod_init()         24ms
  crc64_mod_init()         24ms
  aes_mod_init()           21ms
  chacha_mod_init()        18ms
  gf128hash_mod_init()     17ms
  crc_t10dif_mod_init()    12ms
  poly1305_mod_init()      12ms
  blake2s_mod_init()        9ms

On x86 the boot CPU's features are known once arch_cpu_finalize_init()
has run, and the alternatives are already applied based on them before
the secondary CPUs are started. So these initcalls can also run before
SMP bringup, when code patching only has to synchronize the boot CPU.
The x86 perf code already updates static calls from an early_initcall().

Add cpu_feature_initcall(), which is an early_initcall() if the
architecture selects ARCH_HAS_EARLY_CPU_FEATURES, and a
subsys_initcall() otherwise. So nothing changes for modules or for
other architectures. Select it on x86 and use it for the lib/crypto
and lib/crc initcalls that select optimized code. The ML-DSA initcall
only runs the FIPS self-test, so it stays a subsys_initcall(). The
libgf128hash initcall still runs before the libaes one, as libaes
expects.

With this change the library initcalls take less than 2ms, and all
initcalls are done 263ms earlier.

Signed-off-by: Saurabh Sengar <ssengar@linux.microsoft.com>
---
On x86 this selects the code from the boot CPU's features, rather than
from the features common to all CPUs up at boot. I don't think that
matters: the alternatives are already applied from the boot CPU's
features, the secondary CPUs set XCR0 from them, and a CPU brought
online after these initcalls was never checked either. But please let
me know if CPUs with fewer features than the boot CPU are meant to be
supported.

My patch to batch the static call text pokes on x86 [1] gets all
initcalls done about 108ms earlier here on its own. With this patch
applied it makes no measurable difference on this guest (3435ms vs
3440ms, mean of five boots each), though it may still help elsewhere.

[1] https://lore.kernel.org/r/20261209183846.1067377-2-ssengar@linux.microsoft.com

 arch/Kconfig              |  7 +++++++
 arch/x86/Kconfig          |  1 +
 include/linux/init.h      | 13 +++++++++++++
 include/linux/module.h    |  1 +
 lib/crc/crc-t10dif-main.c |  2 +-
 lib/crc/crc32-main.c      |  2 +-
 lib/crc/crc64-main.c      |  2 +-
 lib/crypto/aes.c          |  2 +-
 lib/crypto/blake2b.c      |  2 +-
 lib/crypto/blake2s.c      |  2 +-
 lib/crypto/chacha.c       |  2 +-
 lib/crypto/curve25519.c   |  2 +-
 lib/crypto/gf128hash.c    |  2 +-
 lib/crypto/nh.c           |  2 +-
 lib/crypto/poly1305.c     |  2 +-
 lib/crypto/sha1.c         |  2 +-
 lib/crypto/sha256.c       |  2 +-
 lib/crypto/sha3.c         |  2 +-
 lib/crypto/sha512.c       |  2 +-
 lib/crypto/sm3.c          |  2 +-
 20 files changed, 38 insertions(+), 16 deletions(-)

diff --git a/arch/Kconfig b/arch/Kconfig
index 1163736de1f9..ce3d406dee23 100644
--- a/arch/Kconfig
+++ b/arch/Kconfig
@@ -377,6 +377,13 @@ config ARCH_HAS_DMA_CLEAR_UNCACHED
 config ARCH_HAS_CPU_FINALIZE_INIT
 	bool
 
+config ARCH_HAS_EARLY_CPU_FEATURES
+	bool
+	help
+	  The CPU features used to select optimized code are known before
+	  the secondary CPUs are started, and all CPUs are expected to have
+	  them, so cpu_feature_initcall()s can run before SMP bringup.
+
 config ARCH_HAS_DELAY_TIMER
 	bool
 
diff --git a/arch/x86/Kconfig b/arch/x86/Kconfig
index 3159852fd6b3..206ac2780f34 100644
--- a/arch/x86/Kconfig
+++ b/arch/x86/Kconfig
@@ -82,6 +82,7 @@ config X86
 	select ARCH_HAS_DELAY_TIMER
 	select ARCH_HAS_DEVMEM_IS_ALLOWED
 	select ARCH_HAS_DMA_OPS			if GART_IOMMU || XEN
+	select ARCH_HAS_EARLY_CPU_FEATURES
 	select ARCH_HAS_EARLY_DEBUG		if KGDB
 	select ARCH_HAS_ELF_RANDOMIZE
 	select ARCH_HAS_EXECMEM_ROX		if X86_64 && (STRICT_MODULE_RWX || STRICT_KERNEL_RWX)
diff --git a/include/linux/init.h b/include/linux/init.h
index 6326c61e2332..59347eb11139 100644
--- a/include/linux/init.h
+++ b/include/linux/init.h
@@ -308,6 +308,19 @@ extern struct module __this_module;
 #define late_initcall(fn)		__define_initcall(fn, 7)
 #define late_initcall_sync(fn)		__define_initcall(fn, 7s)
 
+/*
+ * For initcalls that select optimized code based on the CPU features, e.g.
+ * by enabling static keys or updating static calls. They are early initcalls
+ * if the architecture knows the CPU features before SMP bringup, as patching
+ * code is much cheaper while only one CPU is online. So the only initcalls
+ * they can depend on are other cpu_feature_initcall()s linked before them.
+ */
+#ifdef CONFIG_ARCH_HAS_EARLY_CPU_FEATURES
+#define cpu_feature_initcall(fn)	early_initcall(fn)
+#else
+#define cpu_feature_initcall(fn)	subsys_initcall(fn)
+#endif
+
 #define __initcall(fn) device_initcall(fn)
 
 #define __exitcall(fn)						\
diff --git a/include/linux/module.h b/include/linux/module.h
index 76f4f3596477..a93f7b5c0015 100644
--- a/include/linux/module.h
+++ b/include/linux/module.h
@@ -124,6 +124,7 @@ extern void cleanup_module(void);
 #define device_initcall_sync(fn)	module_init(fn)
 #define late_initcall(fn)		module_init(fn)
 #define late_initcall_sync(fn)		module_init(fn)
+#define cpu_feature_initcall(fn)	module_init(fn)
 
 #define console_initcall(fn)		module_init(fn)
 
diff --git a/lib/crc/crc-t10dif-main.c b/lib/crc/crc-t10dif-main.c
index 08dde238e89f..03a5b7b5214f 100644
--- a/lib/crc/crc-t10dif-main.c
+++ b/lib/crc/crc-t10dif-main.c
@@ -77,7 +77,7 @@ static int __init crc_t10dif_mod_init(void)
 	crc_t10dif_mod_init_arch();
 	return 0;
 }
-subsys_initcall(crc_t10dif_mod_init);
+cpu_feature_initcall(crc_t10dif_mod_init);
 
 static void __exit crc_t10dif_mod_exit(void)
 {
diff --git a/lib/crc/crc32-main.c b/lib/crc/crc32-main.c
index fbb90c9006e5..933ea81edac9 100644
--- a/lib/crc/crc32-main.c
+++ b/lib/crc/crc32-main.c
@@ -93,7 +93,7 @@ static int __init crc32_mod_init(void)
 	crc32_mod_init_arch();
 	return 0;
 }
-subsys_initcall(crc32_mod_init);
+cpu_feature_initcall(crc32_mod_init);
 
 static void __exit crc32_mod_exit(void)
 {
diff --git a/lib/crc/crc64-main.c b/lib/crc/crc64-main.c
index 1337036010fe..98aac34c7b30 100644
--- a/lib/crc/crc64-main.c
+++ b/lib/crc/crc64-main.c
@@ -81,7 +81,7 @@ static int __init crc64_mod_init(void)
 	crc64_mod_init_arch();
 	return 0;
 }
-subsys_initcall(crc64_mod_init);
+cpu_feature_initcall(crc64_mod_init);
 
 static void __exit crc64_mod_exit(void)
 {
diff --git a/lib/crypto/aes.c b/lib/crypto/aes.c
index 7b0486953b4d..91375e2b3400 100644
--- a/lib/crypto/aes.c
+++ b/lib/crypto/aes.c
@@ -2204,7 +2204,7 @@ static int __init aes_mod_init(void)
 	}
 	return 0;
 }
-subsys_initcall(aes_mod_init);
+cpu_feature_initcall(aes_mod_init);
 
 static void __exit aes_mod_exit(void)
 {
diff --git a/lib/crypto/blake2b.c b/lib/crypto/blake2b.c
index 55d6c437f311..67131666a8bb 100644
--- a/lib/crypto/blake2b.c
+++ b/lib/crypto/blake2b.c
@@ -158,7 +158,7 @@ static int __init blake2b_mod_init(void)
 	blake2b_mod_init_arch();
 	return 0;
 }
-subsys_initcall(blake2b_mod_init);
+cpu_feature_initcall(blake2b_mod_init);
 
 static void __exit blake2b_mod_exit(void)
 {
diff --git a/lib/crypto/blake2s.c b/lib/crypto/blake2s.c
index 24f7f34334b0..2a36da24d6ad 100644
--- a/lib/crypto/blake2s.c
+++ b/lib/crypto/blake2s.c
@@ -152,7 +152,7 @@ static int __init blake2s_mod_init(void)
 	blake2s_mod_init_arch();
 	return 0;
 }
-subsys_initcall(blake2s_mod_init);
+cpu_feature_initcall(blake2s_mod_init);
 #endif
 
 MODULE_DESCRIPTION("BLAKE2s hash function");
diff --git a/lib/crypto/chacha.c b/lib/crypto/chacha.c
index 95ecd6f989e3..f01b99e2cc4b 100644
--- a/lib/crypto/chacha.c
+++ b/lib/crypto/chacha.c
@@ -58,7 +58,7 @@ static int __init chacha_mod_init(void)
 	chacha_mod_init_arch();
 	return 0;
 }
-subsys_initcall(chacha_mod_init);
+cpu_feature_initcall(chacha_mod_init);
 
 static void __exit chacha_mod_exit(void)
 {
diff --git a/lib/crypto/curve25519.c b/lib/crypto/curve25519.c
index 01e265dfbcd9..4ea95b96b9eb 100644
--- a/lib/crypto/curve25519.c
+++ b/lib/crypto/curve25519.c
@@ -65,7 +65,7 @@ static int __init curve25519_mod_init(void)
 	curve25519_mod_init_arch();
 	return 0;
 }
-subsys_initcall(curve25519_mod_init);
+cpu_feature_initcall(curve25519_mod_init);
 
 static void __exit curve25519_mod_exit(void)
 {
diff --git a/lib/crypto/gf128hash.c b/lib/crypto/gf128hash.c
index 5b8ae98cafed..2d2c3bf420fa 100644
--- a/lib/crypto/gf128hash.c
+++ b/lib/crypto/gf128hash.c
@@ -431,7 +431,7 @@ static int __init gf128hash_mod_init(void)
 	gf128hash_mod_init_arch();
 	return 0;
 }
-subsys_initcall(gf128hash_mod_init);
+cpu_feature_initcall(gf128hash_mod_init);
 
 static void __exit gf128hash_mod_exit(void)
 {
diff --git a/lib/crypto/nh.c b/lib/crypto/nh.c
index e1d0095b5289..e079d33184b2 100644
--- a/lib/crypto/nh.c
+++ b/lib/crypto/nh.c
@@ -70,7 +70,7 @@ static int __init nh_mod_init(void)
 	nh_mod_init_arch();
 	return 0;
 }
-subsys_initcall(nh_mod_init);
+cpu_feature_initcall(nh_mod_init);
 
 static void __exit nh_mod_exit(void)
 {
diff --git a/lib/crypto/poly1305.c b/lib/crypto/poly1305.c
index f08abf4c0a62..617fb94bff94 100644
--- a/lib/crypto/poly1305.c
+++ b/lib/crypto/poly1305.c
@@ -88,7 +88,7 @@ static int __init poly1305_mod_init(void)
 	poly1305_mod_init_arch();
 	return 0;
 }
-subsys_initcall(poly1305_mod_init);
+cpu_feature_initcall(poly1305_mod_init);
 
 static void __exit poly1305_mod_exit(void)
 {
diff --git a/lib/crypto/sha1.c b/lib/crypto/sha1.c
index c4361ef77166..433cf0d8d00d 100644
--- a/lib/crypto/sha1.c
+++ b/lib/crypto/sha1.c
@@ -324,7 +324,7 @@ static int __init sha1_mod_init(void)
 	}
 	return 0;
 }
-subsys_initcall(sha1_mod_init);
+cpu_feature_initcall(sha1_mod_init);
 
 static void __exit sha1_mod_exit(void)
 {
diff --git a/lib/crypto/sha256.c b/lib/crypto/sha256.c
index e8c346f563c5..aecc04a7e85f 100644
--- a/lib/crypto/sha256.c
+++ b/lib/crypto/sha256.c
@@ -501,7 +501,7 @@ static int __init sha256_mod_init(void)
 	}
 	return 0;
 }
-subsys_initcall(sha256_mod_init);
+cpu_feature_initcall(sha256_mod_init);
 
 static void __exit sha256_mod_exit(void)
 {
diff --git a/lib/crypto/sha3.c b/lib/crypto/sha3.c
index 286a2373c156..bcbafa30918d 100644
--- a/lib/crypto/sha3.c
+++ b/lib/crypto/sha3.c
@@ -399,7 +399,7 @@ static int __init sha3_mod_init(void)
 	}
 	return 0;
 }
-subsys_initcall(sha3_mod_init);
+cpu_feature_initcall(sha3_mod_init);
 
 static void __exit sha3_mod_exit(void)
 {
diff --git a/lib/crypto/sha512.c b/lib/crypto/sha512.c
index 0dd6fb4ca15b..a9a53a3a8840 100644
--- a/lib/crypto/sha512.c
+++ b/lib/crypto/sha512.c
@@ -428,7 +428,7 @@ static int __init sha512_mod_init(void)
 	}
 	return 0;
 }
-subsys_initcall(sha512_mod_init);
+cpu_feature_initcall(sha512_mod_init);
 
 static void __exit sha512_mod_exit(void)
 {
diff --git a/lib/crypto/sm3.c b/lib/crypto/sm3.c
index 42198c724c49..f666a7395fb4 100644
--- a/lib/crypto/sm3.c
+++ b/lib/crypto/sm3.c
@@ -231,7 +231,7 @@ static int __init sm3_mod_init(void)
 	sm3_mod_init_arch();
 	return 0;
 }
-subsys_initcall(sm3_mod_init);
+cpu_feature_initcall(sm3_mod_init);
 
 static void __exit sm3_mod_exit(void)
 {
-- 
2.43.0

