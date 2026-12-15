Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797317426;
	b=jfsw9jvIJSCsvL+BHI8DOhYPJbq8izJfEt/gBtQxqGUaRdD+dw+xoj509H0XQgoCPLdK
	 OkO+w2Zm2Zu0eP0ZbwbUK+PS3X+PqeledgOs41HXK2cVrHxz3VGiLvrdSIetZqr3zRBJF
	 xUdiFe0tS3sjpl04VlpHaulozI8O54fG2Ib9gFyeF5dgCC7MOpCnc7Bvw5RxBZ2ueCCiv
	 Lv9khEktVlAmwtvfh9i7XmWCispxzwTzt9zew6foIUsPzEo9FAXBYxFMxzvxM76pJ10ef
	 hw/0/ZZKgThv1KJkVrQu6a86RQ0xOGaV3Gyzudot7x0BVikQRP9MR3vwhfD3tKzPUUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797317426;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qN/DUrZSg9IkmoaSW9ntcNUD8880sX4gFIFYyG3ryjg=;
	b=g+9t9cOGDwFDg+dN1ADy37PxuFgnKw8laMxAJdKEcsHKii8mv+d1805XRuuMzFkXGWsx
	 DKx+yaufB7CBb9CHEB7CHeJai3NTG1NVXxyod+lYJxxmIJMOYmKh1YfTDhH8vtMH9jblq
	 utTBiUUQJcpwXfWzrYTWgbGyKetnA135l8C2ArpsOmF7u3CgQTc/2NFF7T/h37mec6PG8
	 zVkYKzUbZ2ThOBrmHvJV4RJHKTJdAm9LxPElHdiGzIuB2K/htl1ajRVDpFVOWNwSM8c0j
	 Nu7R0OlFH+IDn4tmY8aUlR4iZX2CSLcwrYrvZTXGv/nrBTRqtog2mK6PZzFeNoLLh1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dq+2Xj+B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A9AE606A31D;
	Tue, 15 Dec 2026 06:50:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dq+2Xj+B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D293A1F00936;
	Tue, 15 Dec 2026 06:50:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797317426;
	bh=qN/DUrZSg9IkmoaSW9ntcNUD8880sX4gFIFYyG3ryjg=;
	h=From:To:Cc:Subject:Date;
	b=Dq+2Xj+Bnrq5OSEF+6IiGChI1cRYYqWCgUBMlBOlomRNqAefkylavSDoduJQzBkea
	 ai46SD6KvkXSTs9xy1yMKliJuboTzi0//hS2NhM/XgARi1h7mChJGzbs45yVVEYQ6j
	 flVtnc4Tw3SeJlCQ38iDNfN7KjrT2aFddRVd6cqLmwdP/uGRl8QRFB6VZHpbFaQK4z
	 ZqbikD2BihufaMZ1KjkmG9wcNc9AuPmcvFbalXbYdr4jEEkloKZp6n5mGUZ2b/kHzn
	 yAfVmHRb/em+/vPbgxIoad82d7hEZGvA8D4AVZgxxgumlZo6cwWVJKmT02r8gQJNts
	 KgrywyO73tXCA==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	x86@kernel.org,
	Lukas Beckmann <lbckmnn@mailbox.org>,
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH] lib/crc: tests: Test longer lengths up to 1 MiB
Date: Mon, 14 Dec 2026 22:50:20 -0800
Message-ID: <20261215065020.567530-1-ebiggers@kernel.org>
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

Previously, crc_kunit only tested lengths up to 16 KiB.  This left
chunking loops for larger inputs untested, such as x86's 32 KiB
kernel-mode FPU sections and powerpc's 32 KiB MAX_SIZE loop.

Increasing the max length used by the CRC_KUNIT_NUM_TEST_ITERS fuzz
iterations could easily do that, but that would increase test runtime
linearly and reduce testing of short lengths.

Instead, increase the test buffer to 1 MiB and add crc_test_long(),
which specifically tests long lengths.  It tests lengths around the
known chunk boundaries as well as a few random lengths.  It computes the
expected CRC values incrementally using shorter lengths, which are
already verified against crc_ref().

Also add longer lengths (64 KiB, 256 KiB, 1 MiB) to crc_benchmark()
while keeping the benchmark warm-up chunk size at 16 KiB.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 lib/crc/tests/crc_kunit.c | 106 +++++++++++++++++++++++++++++++++-----
 1 file changed, 92 insertions(+), 14 deletions(-)

diff --git a/lib/crc/tests/crc_kunit.c b/lib/crc/tests/crc_kunit.c
index 9428cd9136253..89213eb06aa14 100644
--- a/lib/crc/tests/crc_kunit.c
+++ b/lib/crc/tests/crc_kunit.c
@@ -15,10 +15,12 @@
 #include <linux/crc32c.h>
 #include <linux/crc64.h>
 #include <linux/prandom.h>
+#include <linux/sizes.h>
 #include <linux/vmalloc.h>
 
 #define CRC_KUNIT_SEED			42
-#define CRC_KUNIT_MAX_LEN		16384
+#define CRC_KUNIT_SHORT_MAX_LEN		SZ_16K
+#define CRC_KUNIT_MAX_LEN		SZ_1M
 #define CRC_KUNIT_NUM_TEST_ITERS	1000
 
 static struct rnd_state rng;
@@ -142,6 +144,16 @@ static size_t generate_random_length(size_t max_length)
 	return len % (max_length + 1);
 }
 
+/* Generate a random offset into test_buffer for a message of length @len. */
+static size_t generate_random_offset(size_t len)
+{
+	if (rand32() % 2 == 0)
+		/* Use a random alignment mod 64 */
+		return min(rand32() % 64, test_buflen - len);
+	/* Go up to the guard page, to catch buffer overreads */
+	return test_buflen - len;
+}
+
 #define IRQ_TEST_DATA_LEN 512
 #define IRQ_TEST_NUM_BUFFERS 3 /* matches max concurrency level */
 
@@ -190,6 +202,78 @@ static void crc_interrupt_context_test(struct kunit *test,
 	kunit_run_irq_test(test, crc_irq_test_func, 100000, &state);
 }
 
+/*
+ * Compute the CRC of a long message incrementally in small chunks using
+ * v->func() itself.  Since crc_test() already verifies v->func() against
+ * crc_ref() for short lengths, this provides a fast reference for long lengths
+ * without running the slow bit-at-a-time crc_ref() over megabytes of data.
+ */
+static u64 crc_incremental(const struct crc_variant *v, u64 crc, const u8 *p,
+			   size_t len)
+{
+	while (len != 0) {
+		size_t n = min(len, 1 + rand32() % CRC_KUNIT_SHORT_MAX_LEN);
+
+		crc = v->func(crc, p, n);
+		p += n;
+		len -= n;
+	}
+	return crc;
+}
+
+static void crc_test_long_len(struct kunit *test, const struct crc_variant *v,
+			      size_t len)
+{
+	u64 init_crc, expected_crc, actual_crc;
+	size_t offset;
+
+	KUNIT_ASSERT_LE(test, len, CRC_KUNIT_MAX_LEN);
+	init_crc = generate_random_initial_crc(v);
+	offset = generate_random_offset(len);
+
+	expected_crc = crc_incremental(v, init_crc, &test_buffer[offset], len);
+	actual_crc = v->func(init_crc, &test_buffer[offset], len);
+	KUNIT_EXPECT_EQ_MSG(test, expected_crc, actual_crc,
+			    "Wrong result with len=%zu offset=%zu", len,
+			    offset);
+}
+
+/*
+ * Test longer lengths up to CRC_KUNIT_MAX_LEN (1 MiB) to cover chunking loops
+ * such as kernel-mode FPU yielding.  Verify against incremental short-chunk
+ * calls rather than the bit-at-a-time crc_ref() to keep test runtime low.
+ */
+static void crc_test_long(struct kunit *test, const struct crc_variant *v)
+{
+	/*
+	 * Lengths around the chunk boundaries of powerpc's 32 KiB MAX_SIZE loop
+	 * and x86's 32 KiB kernel-mode FPU sections.  x86 doesn't split off a
+	 * tail of 128 bytes or fewer, or 512 bytes or fewer for crc32c_arch().
+	 */
+	static const size_t boundary_lens[] = {
+		SZ_32K - 1, SZ_32K, SZ_32K + 1,
+		SZ_32K + 128, SZ_32K + 129, SZ_32K + 512, SZ_32K + 513,
+		SZ_64K - 1, SZ_64K, SZ_64K + 1,
+		SZ_64K + 129, SZ_64K + 513,
+		CRC_KUNIT_MAX_LEN,
+	};
+	size_t i, min_len;
+
+	for (i = 0; i < ARRAY_SIZE(boundary_lens); i++)
+		crc_test_long_len(test, v, boundary_lens[i]);
+
+	/*
+	 * Also test one random length in each power-of-two range from 16 KiB to
+	 * 1 MiB, i.e. a length in the range (min_len, 2 * min_len].
+	 */
+	for (min_len = CRC_KUNIT_SHORT_MAX_LEN; min_len < CRC_KUNIT_MAX_LEN;
+	     min_len *= 2) {
+		size_t len = min_len + 1 + rand32() % min_len;
+
+		crc_test_long_len(test, v, len);
+	}
+}
+
 /* Test that v->func gives the same CRCs as a reference implementation. */
 static void crc_test(struct kunit *test, const struct crc_variant *v)
 {
@@ -200,17 +284,8 @@ static void crc_test(struct kunit *test, const struct crc_variant *v)
 		size_t len, offset;
 
 		init_crc = generate_random_initial_crc(v);
-		len = generate_random_length(CRC_KUNIT_MAX_LEN);
-
-		/* Generate a random offset. */
-		if (rand32() % 2 == 0) {
-			/* Use a random alignment mod 64 */
-			offset = rand32() % 64;
-			offset = min(offset, CRC_KUNIT_MAX_LEN - len);
-		} else {
-			/* Go up to the guard page, to catch buffer overreads */
-			offset = test_buflen - len;
-		}
+		len = generate_random_length(CRC_KUNIT_SHORT_MAX_LEN);
+		offset = generate_random_offset(len);
 
 		if (rand32() % 8 == 0)
 			/* Refresh the data occasionally. */
@@ -227,6 +302,8 @@ static void crc_test(struct kunit *test, const struct crc_variant *v)
 				    len, offset);
 	}
 
+	/* This relies on the above crc_ref() checks, so it must come after. */
+	crc_test_long(test, v);
 	crc_interrupt_context_test(test, v);
 }
 
@@ -236,6 +313,7 @@ crc_benchmark(struct kunit *test,
 {
 	static const size_t lens_to_test[] = {
 		1, 16, 64, 127, 128, 200, 256, 511, 512, 1024, 3173, 4096, 16384,
+		65536, 262144, 1048576,
 	};
 	size_t len, i, j, num_iters;
 	/*
@@ -250,8 +328,8 @@ crc_benchmark(struct kunit *test,
 		kunit_skip(test, "not enabled");
 
 	/* warm-up */
-	for (i = 0; i < 10000000; i += CRC_KUNIT_MAX_LEN)
-		crc = crc_func(crc, test_buffer, CRC_KUNIT_MAX_LEN);
+	for (i = 0; i < 10000000; i += CRC_KUNIT_SHORT_MAX_LEN)
+		crc = crc_func(crc, test_buffer, CRC_KUNIT_SHORT_MAX_LEN);
 
 	for (i = 0; i < ARRAY_SIZE(lens_to_test); i++) {
 		len = lens_to_test[i];

base-commit: 798bb7cc5b1fadd8fbc08e218a509c04ff53d952
-- 
2.56.1

