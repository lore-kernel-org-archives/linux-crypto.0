Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462257;
	b=M20NmCSGOcqhuUFmDhmW3Ft8K2D5p/YfBASYOe7lp8ucO8BLWnsn3OkoQ6rXzkfbWey8
	 +g1DGuMU+4X5AbLODcqwMy/lTKv2beJzHMNxX6yFpnntRwU8du0MvliW3LLW7LD/b/CKl
	 yc06IlhK2uaZghum6PSv5+onoBxeqMkG5r01UDq3hIeiG23QqwW1GWmeWLuidegHku8sL
	 lFD7cRu1wkQdQ7mAtaKF5OtnedQWNZZgnYw+B2zvM9icB18PhQ1pHVxv1BzpibGJh7NUp
	 z1MA/6pgJekXUkEwR2XxpzWyEIjNGMbqV/0slY1U8wmX18MKs3blPVA/pik1xhaA1aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462257;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s9ni2ZZ80TcxPrRtMeF4u4tG3aNkFPZKxuVqP2vXG98=;
	b=SXqqYwQ90PzKszP3OGykoEW/p8Qy47ukV7OpT8t5kuyCnubJfHdaBE6Nj9bNvUC33e4w
	 v7AmvgGp4EKQhdOYHSUwxrdV5KX5Ub5txK7bBztBHppjJlo1JaX/0/Y2A3FMAWeC+mucS
	 9sU+g1/euw958lzdIZLEZpS4OPaULniRXUUfBRg9SYEVXoYvPTpETzsxM82qA8XU6cHe7
	 jIZ+iJhBNXh26GzR9L4Ithm2eSnve75yIqzLw0DhhQxM6CcGG/RLTHtfWsaT8HMDTQe6o
	 x0MDpLF1hLuNDNBv2/VzXAhzmFAN3eoewsprJ1XTNjBTMVPEq8GOJtbzINfU0F6il4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c9tuTavz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2065D606A31D;
	Wed, 16 Dec 2026 23:04:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c9tuTavz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 730BA1F01566;
	Wed, 16 Dec 2026 23:04:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797462256;
	bh=s9ni2ZZ80TcxPrRtMeF4u4tG3aNkFPZKxuVqP2vXG98=;
	h=From:To:Cc:Subject:Date;
	b=c9tuTavza2+WorVFHnvHnYjSs6WVwmrN5JBS7lscXsT5loig64MV7LfgTcGsA3tk+
	 pO6BoO01/nHLaiKq6CnYAg0kJSDZk31XllKJMbqFmwcZ43utMoOM8D0X/q0ppchHgB
	 T2tLUh2Rm7QaUgmupF4G9KNbp8Ig557LxR3FSIJVv5x2m9wc50RDbfgRaKCZvoKL6R
	 1Jto7pAB6CuqJZSfTVQcm7ZLnWNKZALoMC1AHyT214Fg9gdDishUb+4rV8+LdpiruJ
	 xglp0KtdWATA0/DAtrYKiA3gLiw8AeHwd8/qxkoVGMZI6xeYB0//LzRikP3oVqI2EK
	 Tv8IfmRQvKRNA==
From: Eric Biggers <ebiggers@kernel.org>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	linux-crypto@vger.kernel.org
Cc: Eric Biggers <ebiggers@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH] crypto: af_alg - Register af_alg_restrict at boot even if af_alg is modular
Date: Wed, 16 Dec 2026 15:04:01 -0800
Message-ID: <20261216230401.82707-1-ebiggers@kernel.org>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Currently, the /proc/sys/crypto/af_alg_restrict sysctl is registered by
the af_alg module.

When CONFIG_CRYPTO_USER_API=m, this means that the sysctl doesn't exist
until af_alg.ko is loaded.  In this case, if the system administrator
chooses to completely disable AF_ALG by setting
'crypto.af_alg_restrict = 2' in /etc/sysctl.d/, it has no effect if
af_alg.ko isn't loaded yet.  Userspace programs using AF_ALG later (e.g.
to exploit a security vulnerability) then cause af_alg.ko to be loaded
with the default crypto.af_alg_restrict = 1.

That can be worked around by blacklisting af_alg.ko instead, which of
course works only when it's actually a module, not built-in.  Needing
two different solutions depending on the value of the tristate isn't
ideal and is an unnecessary source of error.

Instead, move the af_alg_restrict variable and its sysctl registration
into a new built-in file crypto/af_alg_sysctl.c, compiled whenever
CONFIG_CRYPTO_USER_API is y or m and CONFIG_SYSCTL=y.

Fixes: 2f204fe718f5 ("crypto: af_alg - Add af_alg_restrict sysctl, defaulting to 1")
Cc: stable@vger.kernel.org
Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 crypto/Makefile         |  3 +++
 crypto/af_alg.c         | 28 +++-------------------------
 crypto/af_alg_sysctl.c  | 34 ++++++++++++++++++++++++++++++++++
 include/crypto/if_alg.h | 15 +++++++++++++++
 4 files changed, 55 insertions(+), 25 deletions(-)
 create mode 100644 crypto/af_alg_sysctl.c

diff --git a/crypto/Makefile b/crypto/Makefile
index 968d862c65ae5..5db935ea2e9df 100644
--- a/crypto/Makefile
+++ b/crypto/Makefile
@@ -160,6 +160,9 @@ jitterentropy_rng-y := jitterentropy.o jitterentropy-kcapi.o
 obj-$(CONFIG_CRYPTO_JITTERENTROPY_TESTINTERFACE) += jitterentropy-testing.o
 obj-$(CONFIG_CRYPTO_BENCHMARK) += tcrypt.o
 obj-$(CONFIG_CRYPTO_USER_API) += af_alg.o
+ifdef CONFIG_CRYPTO_USER_API
+obj-$(CONFIG_SYSCTL) += af_alg_sysctl.o
+endif
 obj-$(CONFIG_CRYPTO_USER_API_HASH) += algif_hash.o
 obj-$(CONFIG_CRYPTO_USER_API_SKCIPHER) += algif_skcipher.o
 obj-$(CONFIG_CRYPTO_USER_API_RNG) += algif_rng.o
diff --git a/crypto/af_alg.c b/crypto/af_alg.c
index 097e20abc9871..2f3fdc70df35a 100644
--- a/crypto/af_alg.c
+++ b/crypto/af_alg.c
@@ -23,28 +23,11 @@
 #include <linux/sched/signal.h>
 #include <linux/security.h>
 #include <linux/string.h>
-#include <linux/sysctl.h>
 #include <linux/user_namespace.h>
 #include <keys/user-type.h>
 #include <keys/trusted-type.h>
 #include <keys/encrypted-type.h>
 
-static int af_alg_restrict = 1;
-
-static const struct ctl_table af_alg_table[] = {
-	{
-		.procname       = "af_alg_restrict",
-		.data           = &af_alg_restrict,
-		.maxlen         = sizeof(int),
-		.mode           = 0644,
-		.proc_handler   = proc_dointvec_minmax,
-		.extra1		= SYSCTL_ZERO,
-		.extra2		= SYSCTL_TWO,
-	},
-};
-
-static struct ctl_table_header *af_alg_header;
-
 struct alg_type_list {
 	const struct af_alg_type *type;
 	struct list_head list;
@@ -138,7 +121,7 @@ static bool af_alg_capable(void)
 int af_alg_check_restriction(const char *name,
 			     const struct af_alg_allowlist_entry allowlist[])
 {
-	int level = READ_ONCE(af_alg_restrict);
+	int level = af_alg_get_restrict();
 
 	if (level == 0)
 		return 0;
@@ -562,7 +545,7 @@ static int alg_create(struct net *net, struct socket *sock, int protocol,
 	struct sock *sk;
 	int err;
 
-	if (READ_ONCE(af_alg_restrict) == 2)
+	if (af_alg_get_restrict() == 2)
 		return -EAFNOSUPPORT;
 
 	if (sock->type != SOCK_SEQPACKET)
@@ -1284,11 +1267,9 @@ static int __init af_alg_init(void)
 {
 	int err;
 
-	af_alg_header = register_sysctl("crypto", af_alg_table);
-
 	err = proto_register(&alg_proto, 0);
 	if (err)
-		goto out_unregister_sysctl;
+		return err;
 
 	err = sock_register(&alg_family);
 	if (err)
@@ -1298,8 +1279,6 @@ static int __init af_alg_init(void)
 
 out_unregister_proto:
 	proto_unregister(&alg_proto);
-out_unregister_sysctl:
-	unregister_sysctl_table(af_alg_header);
 	return err;
 }
 
@@ -1307,7 +1286,6 @@ static void __exit af_alg_exit(void)
 {
 	sock_unregister(PF_ALG);
 	proto_unregister(&alg_proto);
-	unregister_sysctl_table(af_alg_header);
 }
 
 module_init(af_alg_init);
diff --git a/crypto/af_alg_sysctl.c b/crypto/af_alg_sysctl.c
new file mode 100644
index 0000000000000..8289958af9e1a
--- /dev/null
+++ b/crypto/af_alg_sysctl.c
@@ -0,0 +1,34 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * Sysctl for AF_ALG restriction level.  This is built-in rather than part of
+ * af_alg.ko so that it can be set before af_alg.ko is loaded.
+ *
+ * Copyright 2026 Google LLC
+ */
+
+#include <crypto/if_alg.h>
+#include <linux/export.h>
+#include <linux/init.h>
+#include <linux/sysctl.h>
+
+int af_alg_restrict = AF_ALG_RESTRICT_DEFAULT;
+EXPORT_SYMBOL_FOR_MODULES(af_alg_restrict, "af_alg");
+
+static const struct ctl_table af_alg_table[] = {
+	{
+		.procname	= "af_alg_restrict",
+		.data		= &af_alg_restrict,
+		.maxlen		= sizeof(int),
+		.mode		= 0644,
+		.proc_handler	= proc_dointvec_minmax,
+		.extra1		= SYSCTL_ZERO,
+		.extra2		= SYSCTL_TWO,
+	},
+};
+
+static int __init af_alg_sysctl_init(void)
+{
+	register_sysctl_init("crypto", af_alg_table);
+	return 0;
+}
+subsys_initcall(af_alg_sysctl_init);
diff --git a/include/crypto/if_alg.h b/include/crypto/if_alg.h
index ac2e3365f2e2d..3b8ca574006b7 100644
--- a/include/crypto/if_alg.h
+++ b/include/crypto/if_alg.h
@@ -283,5 +283,20 @@ int af_alg_get_rsgl(struct sock *sk, struct msghdr *msg, int flags,
 	(CRYPTO_ALG_ASYNC | CRYPTO_ALG_ALLOCATES_MEMORY | \
 	 CRYPTO_ALG_KERN_DRIVER_ONLY)
 
+#define AF_ALG_RESTRICT_DEFAULT 1
+
+#ifdef CONFIG_SYSCTL
+extern int af_alg_restrict;
+
+static inline int af_alg_get_restrict(void)
+{
+	return READ_ONCE(af_alg_restrict);
+}
+#else
+static inline int af_alg_get_restrict(void)
+{
+	return AF_ALG_RESTRICT_DEFAULT;
+}
+#endif
 
 #endif	/* _CRYPTO_IF_ALG_H */

base-commit: 33ef9b450225bf0e6d6578849a4491476db4c232
-- 
2.56.1

