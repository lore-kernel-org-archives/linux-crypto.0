Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797994871;
	b=0JGp3MIDQhgn7MWSgteiAZ+UlUXUO9lxhydpv9pbGHGomwUoZH3P+tg5HGA0gDS7LI8D
	 dkkkCfT1wKUrt7/EDcmybawUnq5i7KmA2jR1LL2Ih/yhEF+fkWZKCzeh8uR8Kwd1g0AtQ
	 g255jiLqUS2InyoPhbIs7pUlYO2WKtXAQNQI0S6Pdmk1TnrQbg14tl4XfBjxVYUpa+MKU
	 DCtR+F1Bfkvc5nbQXAEFCTOJLR94EEeC8V4Yv0w4DsDu18GGorNTsqRk+6XU0/DAoZD6v
	 hmCmQLTaxaNhc1GAbO4YK2omZ9QwMal7Ak8QDLuuqdoLw5vj4gU6QoTGoaWf3xaxQUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797994871;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9d05sexIGWBrdTdTkVJSSOHH1Q+Sulb2ks14aEAAgg8=;
	b=MA4aFyiReZDy+VGJVq00q3soBTzhXi9xsSH3zKljgxu1Q35u369wBm25N0avV+UGwfZs
	 59m+5fvzqWH4uZIIjwV7v2oxq8g5PE7uFLx5l2aivYJFxZInzreYS0oAJ6gqmbErN6nh9
	 4JiCs8crqIfu8XqjOF4FDY3LwK3esZayf3HOU08QV0L2Tk4TWLPukU+TdEapQtTGcihvP
	 CBaEZixIfJO6EX0qNRViAyWrEjuVaTMWJBVBa7LiVECDLx5iXNna1SxyFzmt9tKKZujd6
	 P344qJoHi+aeQTwFqrWBhmW6035KhsRJe7C1/CHkmt+O7zu9up3JOXmIhMur8v/cC8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dJgN57UJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 704B560A262E;
	Wed, 23 Dec 2026 03:01:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dJgN57UJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2B571F000DA;
	Wed, 23 Dec 2026 03:01:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797994871;
	bh=9d05sexIGWBrdTdTkVJSSOHH1Q+Sulb2ks14aEAAgg8=;
	h=From:To:Cc:Subject:Date;
	b=dJgN57UJtLlCGAmtosb4eFAthqXZBFWDPR63zGY1VActMDR2ZLytEpfj5WNoihup5
	 nAUizRWj3eJ3jSqqOFzScY5BxZtDHtamnuC7za7+YkqQYvqy82JKkHDYHpH6QtXgoQ
	 xd4aCoezSPUujIOCJEbiSsgiO2oxQvNUar5LINKeBWS5V0AldBv1C4ujx5+a0BzH2u
	 a/XYYMyrsfPtLLPNP5LMBJdygQVvJS9Jozu3Uy9+EoMJTppbay+ksPg1OkvA8aHQDL
	 JWta+6wPIphYfK/FxvcY15XNsqmlg/5JBX7wnhZbPOFNcDJgIsUKLOnk35UZwla3Nm
	 2N9Moi5JrDMtg==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	linux-s390@vger.kernel.org,
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH] tools/testing/crypto: Remove unused chacha20-s390 test module
Date: Tue, 22 Dec 2026 19:00:37 -0800
Message-ID: <20261223030037.45272-1-ebiggers@kernel.org>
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

When the s390 implementation of the ChaCha library was added in v5.19, a
standalone test module was added to test and benchmark it.

Now that the ChaCha KUnit test suite serves that purpose, this
architecture-specific test module is redundant.

Also, it's been broken since at least v6.18, since it hardcodes skcipher
driver names that were changed in v6.18.  Indeed, this test module isn't
wired up to anything; it most likely has never been run after its
initial contribution in v5.19.

Remove it.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---

This patch is targeting libcrypto-fixes.

 tools/testing/crypto/chacha20-s390/Makefile   |  12 -
 .../testing/crypto/chacha20-s390/run-tests.sh |  34 --
 .../crypto/chacha20-s390/test-cipher.c        | 368 ------------------
 3 files changed, 414 deletions(-)
 delete mode 100644 tools/testing/crypto/chacha20-s390/Makefile
 delete mode 100644 tools/testing/crypto/chacha20-s390/run-tests.sh
 delete mode 100644 tools/testing/crypto/chacha20-s390/test-cipher.c

diff --git a/tools/testing/crypto/chacha20-s390/Makefile b/tools/testing/crypto/chacha20-s390/Makefile
deleted file mode 100644
index db81cd2fb9c5e..0000000000000
--- a/tools/testing/crypto/chacha20-s390/Makefile
+++ /dev/null
@@ -1,12 +0,0 @@
-# SPDX-License-Identifier: GPL-2.0
-#
-# Copyright (C) 2022 Red Hat, Inc.
-# Author: Vladis Dronov <vdronoff@gmail.com>
-
-obj-m += test_cipher.o
-test_cipher-y := test-cipher.o
-
-all:
-	make -C /lib/modules/$(shell uname -r)/build/ M=$(PWD) modules
-clean:
-	make -C /lib/modules/$(shell uname -r)/build/ M=$(PWD) clean
diff --git a/tools/testing/crypto/chacha20-s390/run-tests.sh b/tools/testing/crypto/chacha20-s390/run-tests.sh
deleted file mode 100644
index 43108794b9969..0000000000000
--- a/tools/testing/crypto/chacha20-s390/run-tests.sh
+++ /dev/null
@@ -1,34 +0,0 @@
-#!/bin/bash
-# SPDX-License-Identifier: GPL-2.0
-#
-# Copyright (C) 2022 Red Hat, Inc.
-# Author: Vladis Dronov <vdronoff@gmail.com>
-#
-# This script runs (via instmod) test-cipher.ko module which invokes
-# generic and s390-native ChaCha20 encryprion algorithms with different
-# size of data. Check 'dmesg' for results.
-#
-# The insmod error is expected:
-# insmod: ERROR: could not insert module test_cipher.ko: Operation not permitted
-
-lsmod | grep chacha | cut -f1 -d' ' | xargs rmmod
-modprobe chacha_generic
-modprobe chacha_s390
-
-# run encryption for different data size, including whole block(s) +/- 1
-insmod test_cipher.ko size=63
-insmod test_cipher.ko size=64
-insmod test_cipher.ko size=65
-insmod test_cipher.ko size=127
-insmod test_cipher.ko size=128
-insmod test_cipher.ko size=129
-insmod test_cipher.ko size=511
-insmod test_cipher.ko size=512
-insmod test_cipher.ko size=513
-insmod test_cipher.ko size=4096
-insmod test_cipher.ko size=65611
-insmod test_cipher.ko size=6291456
-insmod test_cipher.ko size=62914560
-
-# print test logs
-dmesg | tail -170
diff --git a/tools/testing/crypto/chacha20-s390/test-cipher.c b/tools/testing/crypto/chacha20-s390/test-cipher.c
deleted file mode 100644
index 9f61454ed077f..0000000000000
--- a/tools/testing/crypto/chacha20-s390/test-cipher.c
+++ /dev/null
@@ -1,368 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0
- *
- * Copyright (C) 2022 Red Hat, Inc.
- * Author: Vladis Dronov <vdronoff@gmail.com>
- */
-
-#include <asm/elf.h>
-#include <asm/uaccess.h>
-#include <asm/smp.h>
-#include <crypto/skcipher.h>
-#include <crypto/akcipher.h>
-#include <crypto/acompress.h>
-#include <crypto/rng.h>
-#include <crypto/kpp.h>
-#include <crypto/internal/simd.h>
-#include <crypto/chacha.h>
-#include <crypto/aead.h>
-#include <crypto/hash.h>
-#include <linux/crypto.h>
-#include <linux/debugfs.h>
-#include <linux/delay.h>
-#include <linux/err.h>
-#include <linux/fs.h>
-#include <linux/fips.h>
-#include <linux/kernel.h>
-#include <linux/kthread.h>
-#include <linux/module.h>
-#include <linux/sched.h>
-#include <linux/scatterlist.h>
-#include <linux/time.h>
-#include <linux/vmalloc.h>
-#include <linux/zlib.h>
-#include <linux/once.h>
-#include <linux/random.h>
-#include <linux/slab.h>
-#include <linux/string.h>
-
-static unsigned int data_size __read_mostly = 256;
-static unsigned int debug __read_mostly = 0;
-
-/* tie all skcipher structures together */
-struct skcipher_def {
-	struct scatterlist sginp, sgout;
-	struct crypto_skcipher *tfm;
-	struct skcipher_request *req;
-	struct crypto_wait wait;
-};
-
-/* Perform cipher operations with the chacha lib */
-static int test_lib_chacha(u8 *revert, u8 *cipher, u8 *plain)
-{
-	struct chacha_state chacha_state;
-	u8 iv[16], key[32];
-	u64 start, end;
-
-	memset(key, 'X', sizeof(key));
-	memset(iv, 'I', sizeof(iv));
-
-	if (debug) {
-		print_hex_dump(KERN_INFO, "key: ", DUMP_PREFIX_OFFSET,
-			       16, 1, key, 32, 1);
-
-		print_hex_dump(KERN_INFO, "iv:  ", DUMP_PREFIX_OFFSET,
-			       16, 1, iv, 16, 1);
-	}
-
-	/* Encrypt */
-	chacha_init(&chacha_state, (u32 *)key, iv);
-
-	start = ktime_get_ns();
-	chacha_crypt_arch(&chacha_state, cipher, plain, data_size, 20);
-	end = ktime_get_ns();
-
-
-	if (debug)
-		print_hex_dump(KERN_INFO, "encr:", DUMP_PREFIX_OFFSET,
-			       16, 1, cipher,
-			       (data_size > 64 ? 64 : data_size), 1);
-
-	pr_info("lib encryption took: %lld nsec", end - start);
-
-	/* Decrypt */
-	chacha_init(&chacha_state, (u32 *)key, iv);
-
-	start = ktime_get_ns();
-	chacha_crypt_arch(&chacha_state, revert, cipher, data_size, 20);
-	end = ktime_get_ns();
-
-	if (debug)
-		print_hex_dump(KERN_INFO, "decr:", DUMP_PREFIX_OFFSET,
-			       16, 1, revert,
-			       (data_size > 64 ? 64 : data_size), 1);
-
-	pr_info("lib decryption took: %lld nsec", end - start);
-
-	return 0;
-}
-
-/* Perform cipher operations with skcipher */
-static unsigned int test_skcipher_encdec(struct skcipher_def *sk,
-					 int enc)
-{
-	int rc;
-
-	if (enc) {
-		rc = crypto_wait_req(crypto_skcipher_encrypt(sk->req),
-				     &sk->wait);
-		if (rc)
-			pr_info("skcipher encrypt returned with result"
-				"%d\n", rc);
-	}
-	else
-	{
-		rc = crypto_wait_req(crypto_skcipher_decrypt(sk->req),
-				     &sk->wait);
-		if (rc)
-			pr_info("skcipher decrypt returned with result"
-				"%d\n", rc);
-	}
-
-	return rc;
-}
-
-/* Initialize and trigger cipher operations */
-static int test_skcipher(char *name, u8 *revert, u8 *cipher, u8 *plain)
-{
-	struct skcipher_def sk;
-	struct crypto_skcipher *skcipher = NULL;
-	struct skcipher_request *req = NULL;
-	u8 iv[16], key[32];
-	u64 start, end;
-	int ret = -EFAULT;
-
-	skcipher = crypto_alloc_skcipher(name, 0, 0);
-	if (IS_ERR(skcipher)) {
-		pr_info("could not allocate skcipher %s handle\n", name);
-		return PTR_ERR(skcipher);
-	}
-
-	req = skcipher_request_alloc(skcipher, GFP_KERNEL);
-	if (!req) {
-		pr_info("could not allocate skcipher request\n");
-		ret = -ENOMEM;
-		goto out;
-	}
-
-	skcipher_request_set_callback(req, CRYPTO_TFM_REQ_MAY_BACKLOG,
-					  crypto_req_done,
-					  &sk.wait);
-
-	memset(key, 'X', sizeof(key));
-	memset(iv, 'I', sizeof(iv));
-
-	if (crypto_skcipher_setkey(skcipher, key, 32)) {
-		pr_info("key could not be set\n");
-		ret = -EAGAIN;
-		goto out;
-	}
-
-	if (debug) {
-		print_hex_dump(KERN_INFO, "key: ", DUMP_PREFIX_OFFSET,
-			       16, 1, key, 32, 1);
-
-		print_hex_dump(KERN_INFO, "iv:  ", DUMP_PREFIX_OFFSET,
-			       16, 1, iv, 16, 1);
-	}
-
-	sk.tfm = skcipher;
-	sk.req = req;
-
-	/* Encrypt in one pass */
-	sg_init_one(&sk.sginp, plain, data_size);
-	sg_init_one(&sk.sgout, cipher, data_size);
-	skcipher_request_set_crypt(req, &sk.sginp, &sk.sgout,
-				   data_size, iv);
-	crypto_init_wait(&sk.wait);
-
-	/* Encrypt data */
-	start = ktime_get_ns();
-	ret = test_skcipher_encdec(&sk, 1);
-	end = ktime_get_ns();
-
-	if (ret)
-		goto out;
-
-	pr_info("%s tfm encryption successful, took %lld nsec\n", name, end - start);
-
-	if (debug)
-		print_hex_dump(KERN_INFO, "encr:", DUMP_PREFIX_OFFSET,
-			       16, 1, cipher,
-			       (data_size > 64 ? 64 : data_size), 1);
-
-	/* Prepare for decryption */
-	memset(iv, 'I', sizeof(iv));
-
-	sg_init_one(&sk.sginp, cipher, data_size);
-	sg_init_one(&sk.sgout, revert, data_size);
-	skcipher_request_set_crypt(req, &sk.sginp, &sk.sgout,
-				   data_size, iv);
-	crypto_init_wait(&sk.wait);
-
-	/* Decrypt data */
-	start = ktime_get_ns();
-	ret = test_skcipher_encdec(&sk, 0);
-	end = ktime_get_ns();
-
-	if (ret)
-		goto out;
-
-	pr_info("%s tfm decryption successful, took %lld nsec\n", name, end - start);
-
-	if (debug)
-		print_hex_dump(KERN_INFO, "decr:", DUMP_PREFIX_OFFSET,
-			       16, 1, revert,
-			       (data_size > 64 ? 64 : data_size), 1);
-
-	/* Dump some internal skcipher data */
-	if (debug)
-		pr_info("skcipher %s: cryptlen %d blksize %d stride %d "
-			"ivsize %d alignmask 0x%x\n",
-			name, sk.req->cryptlen,
-			crypto_skcipher_blocksize(sk.tfm),
-			crypto_skcipher_alg(sk.tfm)->walksize,
-			crypto_skcipher_ivsize(sk.tfm),
-			crypto_skcipher_alignmask(sk.tfm));
-
-out:
-	if (skcipher)
-		crypto_free_skcipher(skcipher);
-	if (req)
-		skcipher_request_free(req);
-	return ret;
-}
-
-static int __init chacha_s390_test_init(void)
-{
-	u8 *plain = NULL, *revert = NULL;
-	u8 *cipher_generic = NULL, *cipher_s390 = NULL;
-	int ret = -1;
-
-	pr_info("s390 ChaCha20 test module: size=%d debug=%d\n",
-		data_size, debug);
-
-	/* Allocate and fill buffers */
-	plain = vmalloc(data_size);
-	if (!plain) {
-		pr_info("could not allocate plain buffer\n");
-		ret = -2;
-		goto out;
-	}
-	memset(plain, 'a', data_size);
-	get_random_bytes(plain, (data_size > 256 ? 256 : data_size));
-
-	cipher_generic = vzalloc(data_size);
-	if (!cipher_generic) {
-		pr_info("could not allocate cipher_generic buffer\n");
-		ret = -2;
-		goto out;
-	}
-
-	cipher_s390 = vzalloc(data_size);
-	if (!cipher_s390) {
-		pr_info("could not allocate cipher_s390 buffer\n");
-		ret = -2;
-		goto out;
-	}
-
-	revert = vzalloc(data_size);
-	if (!revert) {
-		pr_info("could not allocate revert buffer\n");
-		ret = -2;
-		goto out;
-	}
-
-	if (debug)
-		print_hex_dump(KERN_INFO, "src: ", DUMP_PREFIX_OFFSET,
-			       16, 1, plain,
-			       (data_size > 64 ? 64 : data_size), 1);
-
-	/* Use chacha20 generic */
-	ret = test_skcipher("chacha20-generic", revert, cipher_generic, plain);
-	if (ret)
-		goto out;
-
-	if (memcmp(plain, revert, data_size)) {
-		pr_info("generic en/decryption check FAILED\n");
-		ret = -2;
-		goto out;
-	}
-	else
-		pr_info("generic en/decryption check OK\n");
-
-	memset(revert, 0, data_size);
-
-	/* Use chacha20 s390 */
-	ret = test_skcipher("chacha20-s390", revert, cipher_s390, plain);
-	if (ret)
-		goto out;
-
-	if (memcmp(plain, revert, data_size)) {
-		pr_info("s390 en/decryption check FAILED\n");
-		ret = -2;
-		goto out;
-	}
-	else
-		pr_info("s390 en/decryption check OK\n");
-
-	if (memcmp(cipher_generic, cipher_s390, data_size)) {
-		pr_info("s390 vs generic check FAILED\n");
-		ret = -2;
-		goto out;
-	}
-	else
-		pr_info("s390 vs generic check OK\n");
-
-	memset(cipher_s390, 0, data_size);
-	memset(revert, 0, data_size);
-
-	/* Use chacha20 lib */
-	test_lib_chacha(revert, cipher_s390, plain);
-
-	if (memcmp(plain, revert, data_size)) {
-		pr_info("lib en/decryption check FAILED\n");
-		ret = -2;
-		goto out;
-	}
-	else
-		pr_info("lib en/decryption check OK\n");
-
-	if (memcmp(cipher_generic, cipher_s390, data_size)) {
-		pr_info("lib vs generic check FAILED\n");
-		ret = -2;
-		goto out;
-	}
-	else
-		pr_info("lib vs generic check OK\n");
-
-	pr_info("--- chacha20 s390 test end ---\n");
-
-out:
-	if (plain)
-		vfree(plain);
-	if (cipher_generic)
-		vfree(cipher_generic);
-	if (cipher_s390)
-		vfree(cipher_s390);
-	if (revert)
-		vfree(revert);
-
-	return -1;
-}
-
-static void __exit chacha_s390_test_exit(void)
-{
-	pr_info("s390 ChaCha20 test module exit\n");
-}
-
-module_param_named(size, data_size, uint, 0660);
-module_param(debug, int, 0660);
-MODULE_PARM_DESC(size, "Size of a plaintext");
-MODULE_PARM_DESC(debug, "Debug level (0=off,1=on)");
-
-module_init(chacha_s390_test_init);
-module_exit(chacha_s390_test_exit);
-
-MODULE_DESCRIPTION("s390 ChaCha20 self-test");
-MODULE_AUTHOR("Vladis Dronov <vdronoff@gmail.com>");
-MODULE_LICENSE("GPL v2");

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.56.1

