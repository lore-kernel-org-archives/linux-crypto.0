Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632898;
	b=Pi9tl897o+H6cTARUbwT+p9MW84TqyFhJy4OkT/0SBcQ0Uklk4W96ejWVU99+55yk1te
	 r9bAPZYlZoVBODP1yfXreN6bDBBw5BSBLYfTaKovkWzRSr38+5x1yOsyPQ19DVYaBtCtT
	 65iAzjPcb/n2Pz/sfPuep5jXuHu1Wh4DSrr1R8NCAwXjdGJCHDFBioOv6nId1VRcqvHuV
	 eM+Z+3APy6H4tZjfOu+JhsPNaO4D4NKvWAmypuJWA4qhjbkgBrortHv4UV7ezPs0cHnAp
	 +TRMp7QT+vW9y+rnir6JK7efKmqJ3pjmpfWK9p7OQ4OFCoTtStTGg8u8pLYpzUwNxLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632898;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=iDGILfIICXjEwULiDQClwpw17CtRKr+hL7GKxnMtLrk=;
	b=gcJqD79uoE2L0e+lqB2HTMVjuA3uBMlBWhuQL/YjKH6BDHafFkK/SyWhf7pnIYLQ+Z//
	 ON12+fxspSPOACVTb7vJI4k9P3zlOEy2PAFCBrNEbSIQp5w/6Y2NPcjDHgC625dYAkjmA
	 e9/Tea7l6eLdgj9gqr+2m0AX8KYaCwpH1Bn48vFnj7LSzlminFYxS2ld54p/U64N/SDha
	 KyTwvclpYoydTkW369E8e0VQTWntg2mSfGRKsI3KHkB2a100n/TtLEk0YdedOq+MR7/2U
	 rM7EFlxvB3DOktY5+Jr+MVhn0lBNQW+pZFRe0lqwXyEnj/LNPjPJgPUvSEo+YxmuPBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=xYvH6Ygx;
	arc=none smtp.remote-ip=113.46.200.227
Received: from canpmsgout12.his.huawei.com (canpmsgout12.his.huawei.com [113.46.200.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 675C3606A338;
	Mon,  7 Dec 2026 08:41:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 675C3606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=xYvH6Ygx
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=iDGILfIICXjEwULiDQClwpw17CtRKr+hL7GKxnMtLrk=;
	b=xYvH6YgxjC609SiUlXeJv2K9H1Nficqz7ayhN65PTleWbpP3mNseHwv+pOeZFfvuUuGzno8N8
	YGdtR6/vyaXiQ3EuB8r8zAQTK7rLZgAA44I8IN3W+FE8UdSVx5jjICCVOedDUiZIQ8dgO4vRdX+
	HUveUngVV+BKdUlTZvqbZEo=
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jjbCm0S0dznTWt;
	Mon,  7 Dec 2026 16:40:52 +0800 (CST)
Received: from whupemk300004.china.huawei.com (unknown [7.152.185.168])
	by mail.maildlp.com (Postfix) with ESMTPS id 1BFB240586;
	Mon,  7 Dec 2026 16:41:34 +0800 (CST)
Received: from huawei.com (10.67.174.33) by whupemk300004.china.huawei.com
 (7.152.185.168) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 7 Dec
 2026 16:41:32 +0800
From: Gu Bowen <gubowen5@huawei.com>
To: Herbert Xu <herbert@gondor.apana.org.au>, "David S . Miller"
	<davem@davemloft.net>, David Howells <dhowells@redhat.com>, Lukas Wunner
	<lukas@wunner.de>, Ignat Korchagin <ignat@linux.win>,
	<linux-crypto@vger.kernel.org>, <keyrings@vger.kernel.org>
CC: Stefan Berger <stefanb@linux.ibm.com>, Mimi Zohar <zohar@linux.ibm.com>,
	Roberto Sassu <roberto.sassu@huawei.com>, Dmitry Kasatkin
	<dmitry.kasatkin@gmail.com>, Eric Snowberg <eric.snowberg@oracle.com>,
	Tianjia Zhang <tianjia.zhang@linux.alibaba.com>,
	<linux-kernel@vger.kernel.org>, Lu Jialin <lujialin4@huawei.com>
Subject: [PATCH RFC 1/3] crypto: ecc - add the SM2 P-256 curve and export vli_mod_add()
Date: Mon, 7 Dec 2026 16:58:22 +0800
Message-ID: <20261207085825.2864756-2-gubowen5@huawei.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207085825.2864756-1-gubowen5@huawei.com>
References: <20261207085825.2864756-1-gubowen5@huawei.com>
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 whupemk300004.china.huawei.com (7.152.185.168)

Register the SM2 P-256 curve (GM/T 0003.1-2012, "sm2p256v1") with the
kernel ECC library, with the precomputed Barrett constant
mu = floor(2^512 / p) appended to the prime for use by
vli_mmod_barrett().

The curve is gated off in FIPS mode, like NIST P-192, as SM2 is not
a FIPS-approved algorithm.

Export vli_mod_add() for consumers that need modular addition; the
SM2 implementation added on top is the first user.

Signed-off-by: Gu Bowen <gubowen5@huawei.com>
---
 crypto/ecc.c                  | 11 ++++++++---
 crypto/ecc_curve_defs.h       | 35 +++++++++++++++++++++++++++++++++++
 include/crypto/ecdh.h         |  1 +
 include/crypto/internal/ecc.h | 15 +++++++++++++++
 4 files changed, 59 insertions(+), 3 deletions(-)

diff --git a/crypto/ecc.c b/crypto/ecc.c
index 6696bf0d90a6..0f27e1a4779c 100644
--- a/crypto/ecc.c
+++ b/crypto/ecc.c
@@ -53,7 +53,9 @@ EXPORT_SYMBOL(ecc_get_curve25519);
 const struct ecc_curve *ecc_get_curve(unsigned int curve_id)
 {
 	switch (curve_id) {
-	/* In FIPS mode only allow P256 and higher */
+	/* In FIPS mode only allow FIPS-approved curves (P-256 and
+	 * higher); SM2 is gated off as a non-FIPS-approved algorithm.
+	 */
 	case ECC_CURVE_NIST_P192:
 		return fips_enabled ? NULL : &nist_p192;
 	case ECC_CURVE_NIST_P256:
@@ -62,6 +64,8 @@ const struct ecc_curve *ecc_get_curve(unsigned int curve_id)
 		return &nist_p384;
 	case ECC_CURVE_NIST_P521:
 		return &nist_p521;
+	case ECC_CURVE_SM2_P256:
+		return fips_enabled ? NULL : &sm2_p256;
 	default:
 		return NULL;
 	}
@@ -534,8 +538,8 @@ static void vli_square(u64 *result, const u64 *left, unsigned int ndigits)
 /* Computes result = (left + right) % mod.
  * Assumes that left < mod and right < mod, result != mod.
  */
-static void vli_mod_add(u64 *result, const u64 *left, const u64 *right,
-			const u64 *mod, unsigned int ndigits)
+void vli_mod_add(u64 *result, const u64 *left, const u64 *right,
+		 const u64 *mod, unsigned int ndigits)
 {
 	u64 carry;
 
@@ -547,6 +551,7 @@ static void vli_mod_add(u64 *result, const u64 *left, const u64 *right,
 	if (carry || vli_cmp(result, mod, ndigits) >= 0)
 		vli_sub(result, result, mod, ndigits);
 }
+EXPORT_SYMBOL(vli_mod_add);
 
 /* Computes result = (left - right) % mod.
  * Assumes that left < mod and right < mod, result != mod.
diff --git a/crypto/ecc_curve_defs.h b/crypto/ecc_curve_defs.h
index 0ecade7d02f5..8a26daabdc5a 100644
--- a/crypto/ecc_curve_defs.h
+++ b/crypto/ecc_curve_defs.h
@@ -152,4 +152,39 @@ static const struct ecc_curve ecc_25519 = {
 	.a = curve25519_a,
 };
 
+/* SM2 p256v1 */
+static u64 sm2_p256_g_x[] = { 0x715A4589334C74C7ull, 0x8FE30BBFF2660BE1ull,
+				0x5F9904466A39C994ull, 0x32C4AE2C1F198119ull };
+static u64 sm2_p256_g_y[] = { 0x02DF32E52139F0A0ull, 0xD0A9877CC62A4740ull,
+				0x59BDCEE36B692153ull, 0xBC3736A2F4F6779Cull };
+/*
+ * p = 2^256 - 2^224 - 2^96 + 2^64 - 1
+ * Barrett mu (floor(2^512 / p)) is appended after the prime for
+ * use by vli_mmod_barrett().
+ */
+static u64 sm2_p256_p[] = { 0xFFFFFFFFFFFFFFFFull, 0xFFFFFFFF00000000ull,
+				0xFFFFFFFFFFFFFFFFull, 0xFFFFFFFEFFFFFFFFull,
+				0x0000000200000003ull, 0x0000000200000002ull,
+				0x0000000100000001ull, 0x0000000100000001ull,
+				0x0000000000000001ull };
+static u64 sm2_p256_n[] = { 0x53BBF40939D54123ull, 0x7203DF6B21C6052Bull,
+				0xFFFFFFFFFFFFFFFFull, 0xFFFFFFFEFFFFFFFFull };
+static u64 sm2_p256_a[] = { 0xFFFFFFFFFFFFFFFCull, 0xFFFFFFFF00000000ull,
+				0xFFFFFFFFFFFFFFFFull, 0xFFFFFFFEFFFFFFFFull };
+static u64 sm2_p256_b[] = { 0xDDBCBD414D940E93ull, 0xF39789F515AB8F92ull,
+				0x4D5A9E4BCF6509A7ull, 0x28E9FA9E9D9F5E34ull };
+static struct ecc_curve sm2_p256 = {
+	.name = "sm2_256",
+	.nbits = 256,
+	.g = {
+		.x = sm2_p256_g_x,
+		.y = sm2_p256_g_y,
+		.ndigits = 4,
+	},
+	.p = sm2_p256_p,
+	.n = sm2_p256_n,
+	.a = sm2_p256_a,
+	.b = sm2_p256_b
+};
+
 #endif
diff --git a/include/crypto/ecdh.h b/include/crypto/ecdh.h
index 9784ecdd2fb4..02ccd73316eb 100644
--- a/include/crypto/ecdh.h
+++ b/include/crypto/ecdh.h
@@ -27,6 +27,7 @@
 #define ECC_CURVE_NIST_P256	0x0002
 #define ECC_CURVE_NIST_P384	0x0003
 #define ECC_CURVE_NIST_P521	0x0004
+#define ECC_CURVE_SM2_P256	0x0005
 
 /**
  * struct ecdh - define an ECDH private key
diff --git a/include/crypto/internal/ecc.h b/include/crypto/internal/ecc.h
index d67fe13a543a..fa1ecd46971c 100644
--- a/include/crypto/internal/ecc.h
+++ b/include/crypto/internal/ecc.h
@@ -34,6 +34,7 @@
 #define ECC_CURVE_NIST_P256_DIGITS  4
 #define ECC_CURVE_NIST_P384_DIGITS  6
 #define ECC_CURVE_NIST_P521_DIGITS  9
+#define ECC_CURVE_SM2_P256_DIGITS   4
 #define ECC_MAX_DIGITS              DIV_ROUND_UP(521, 64) /* NIST P521 */
 
 #define ECC_DIGITS_TO_BYTES_SHIFT 3
@@ -211,6 +212,20 @@ int vli_cmp(const u64 *left, const u64 *right, unsigned int ndigits);
 u64 vli_sub(u64 *result, const u64 *left, const u64 *right,
 	    unsigned int ndigits);
 
+/**
+ * vli_mod_add() - Adds right to left modulo mod
+ *
+ * @result:		where to write result
+ * @left:		vli
+ * @right:		vli
+ * @mod:		modulus
+ * @ndigits:		length of all vlis
+ *
+ * Note: assumes that left < mod and right < mod, result != mod.
+ */
+void vli_mod_add(u64 *result, const u64 *left, const u64 *right,
+		 const u64 *mod, unsigned int ndigits);
+
 /**
  * vli_from_be64() - Load vli from big-endian u64 array
  *
-- 
2.43.0

