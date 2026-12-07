Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.217
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632910;
	b=YQuJlp+JasU1DPXZfWZ9KK1jqN+s01085KSXT3ylr2jBpqJKrF6H0ANpuWNwoSMPR7j/
	 IgPTUMfZkx8G2RGfdGqBFxT3spVPGT8Exh3ALIRX1nteFDFyciiKkBSwYr78CxuvMwOVs
	 kD1yi7F5v41BUN/123zb2giu+5aH3WT2fk1AagHtFuVk+5wX6L7mYoFgp1aeChLHKl2le
	 sC6qdsKPU4B4PJ2arKvuT7VdJOay9XFZPV79Rhw6GruRA89lWzvpgn9cVKXMyU0qN3RBz
	 E+vLqw+ctiCQkrOSm4qNp2RgqcNW0CUVcmebAvKHXLaZwf4vXRDqm6bPPrt7IQ1LTWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632910;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=Ne9diqYpcKN5cnBjCygM5vyY4On8lhWRYt4ryp10mY4=;
	b=4qKirryTpLTCLn1x8rtH2oIlCCZO5u1o6iJEtRiABAmtpJf9C7DMagLmKBpqAmCIVB/F
	 5ezuFMwqo6dzc3f3fBZJiAs7r4uCrBlRful4yHFcdCf7/N8+GGZP7/JrFNrGZQeoCwkYZ
	 SjvW+yeK9b3Zi8XNZIih8hDP8230XQqkrfAkAPixCDMYwW7uQEIAD2EoWEpq1u7gi9huO
	 NyOs5UpQM+VF9hXFkVyGmZ/GbXiwtprohx68YW6s+ZZwHRF5SGHg4gCjor0Tynd9ErhsO
	 qyAh4RsUevklxlih76wiZL1YVAH/r0iQ7CRsdRb4GaEcdBrKGDcz0PoEB1bUD/E1BLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=YQznpDDJ;
	arc=none smtp.remote-ip=113.46.200.217
Received: from canpmsgout02.his.huawei.com (canpmsgout02.his.huawei.com [113.46.200.217])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5890606A31D;
	Mon,  7 Dec 2026 08:41:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5890606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=YQznpDDJ
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=Ne9diqYpcKN5cnBjCygM5vyY4On8lhWRYt4ryp10mY4=;
	b=YQznpDDJJmQe33Mq+xiw0B2DtvJmHajEPjwohnSeKfE95obdkluIKyCNmY+4gvxf6B4FQcGEZ
	IKAa6l2sOzkmBiVudWGTOGdqkPtKOERyAmltC3e+I4kFAVNYLXlDqnX8XgAhaqBCcPer4bmxJGz
	WseL3SWLsNha7Fztz4kBEkc=
Received: from mail.maildlp.com (unknown [172.19.162.144])
	by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4jjbBv5xN8zcZyg;
	Mon,  7 Dec 2026 16:40:07 +0800 (CST)
Received: from whupemk300004.china.huawei.com (unknown [7.152.185.168])
	by mail.maildlp.com (Postfix) with ESMTPS id 5A69840538;
	Mon,  7 Dec 2026 16:41:35 +0800 (CST)
Received: from huawei.com (10.67.174.33) by whupemk300004.china.huawei.com
 (7.152.185.168) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 7 Dec
 2026 16:41:33 +0800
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
Subject: [PATCH RFC 2/3] crypto: sm2 - resurrect on top of the crypto_sig API
Date: Mon, 7 Dec 2026 16:58:23 +0800
Message-ID: <20261207085825.2864756-3-gubowen5@huawei.com>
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

Re-introduce the SM2 public key algorithm, removed in commit
46b3ff73afc8 ("crypto: sm2 - Remove sm2 algorithm") because it never
integrated properly with asymmetric_keys: the SM2 digest is computed
over ZA || M, where ZA binds the public key and the user ID, which did
not fit the akcipher-based verification flow where the caller had to
precompute the digest.

The crypto_sig API removes that obstacle: it passes the signature and
the digest as separate arguments, and a "data signature" algorithm may
receive the raw message and do its own digestion. Rebuild SM2
accordingly:

- implemented on the kernel's ECC library (crypto/ecc.c) instead of
  MPILIB, following the ECDSA model: the fixed-width vli primitives
  and ecc_point_mult_shamir() replace the MPI wrapper layer, and the
  curve comes from ecc_get_curve();

- the driver takes the raw message and computes the digest itself:
  ZA = SM3(ENTLA || IDA || a || b || xG || yG || xA || yA) over the
  public key and the default user ID of GM/T 0009-2012, then
  e = SM3(ZA || m);

- public keys are validated with ecc_is_pubkey_valid_full(), which
  the MPI version never performed;

- the operands of the final (e + x1) mod n are reduced below the
  group order first, as vli_mod_add() assumes inputs below the
  modulus (a 256-bit digest or an affine x1 may exceed the order);

- a signature whose s*G + t*Q lands on the point at infinity is
  rejected, as GM/T 0003.2 requires;

- DER parsing stays inside the driver via sm2signature.asn1, as
  GB/T 0003 defines no raw (P1363-style) encoding for SM2
  signatures;

- the digest is computed with the SM3 library (lib/crypto/sm3.c)
  with the hash state on the stack: a verification allocates
  nothing, cannot trigger a module load, and leaves the tfm
  context immutable across verifications.

digest_size reports UINT_MAX rather than the internal SM3 digest
size: SM2 is a data-signature algorithm and the message length is
unbounded, and keyctl KEYCTL_PKEY_VERIFY caps its input at the
reported size.  The keyctl query ABI stores the value in 16 bits,
capping it at 65535 there; the kernel-internal X.509 and PKCS#7
paths do not consult it.

The crypto self-tests cover a fresh set of vectors generated with
OpenSSL over raw messages, plus a negative vector with a tampered
signature byte.

Signed-off-by: Gu Bowen <gubowen5@huawei.com>
---
 crypto/Kconfig           |  17 ++
 crypto/Makefile          |   6 +
 crypto/sm2.c             | 397 +++++++++++++++++++++++++++++++++++++++
 crypto/sm2signature.asn1 |   4 +
 crypto/testmgr.c         |   6 +
 crypto/testmgr.h         |  79 ++++++++
 6 files changed, 509 insertions(+)
 create mode 100644 crypto/sm2.c
 create mode 100644 crypto/sm2signature.asn1

diff --git a/crypto/Kconfig b/crypto/Kconfig
index 6682ac091b38..0f13a710637f 100644
--- a/crypto/Kconfig
+++ b/crypto/Kconfig
@@ -330,6 +330,23 @@ config CRYPTO_ECRDSA
 	  One of the Russian cryptographic standard algorithms (called GOST
 	  algorithms). Only signature verification is implemented.
 
+config CRYPTO_SM2
+	tristate "SM2 (ShangMi 2)"
+	select CRYPTO_LIB_SM3
+	select CRYPTO_ECC
+	select CRYPTO_SIG
+	select ASN1
+	help
+	  SM2 (ShangMi 2) public key algorithm
+
+	  Published by State Encryption Management Bureau, China,
+	  as specified by OSCCA GM/T 0003.1-2012 -- 0003.5-2012.
+
+	  References:
+	  https://datatracker.ietf.org/doc/draft-shen-sm2-ecdsa/
+	  http://www.oscca.gov.cn/sca/xxgk/2010-12/17/content_1002386.shtml
+	  http://www.gmbz.org.cn/main/bzlb.html
+
 config CRYPTO_MLDSA
 	tristate "ML-DSA (Module-Lattice-Based Digital Signature Algorithm)"
 	select CRYPTO_SIG
diff --git a/crypto/Makefile b/crypto/Makefile
index 42a4a0d5a466..d811651036ef 100644
--- a/crypto/Makefile
+++ b/crypto/Makefile
@@ -58,6 +58,12 @@ ecdsa_generic-y += ecdsa-p1363.o
 ecdsa_generic-y += ecdsasignature.asn1.o
 obj-$(CONFIG_CRYPTO_ECDSA) += ecdsa_generic.o
 
+$(obj)/sm2signature.asn1.o: $(obj)/sm2signature.asn1.c $(obj)/sm2signature.asn1.h
+$(obj)/sm2.o: $(obj)/sm2signature.asn1.h
+sm2_generic-y += sm2signature.asn1.o
+sm2_generic-y += sm2.o
+obj-$(CONFIG_CRYPTO_SM2) += sm2_generic.o
+
 obj-$(CONFIG_CRYPTO_MLDSA) += mldsa.o
 
 crypto_acompress-y := acompress.o
diff --git a/crypto/sm2.c b/crypto/sm2.c
new file mode 100644
index 000000000000..56a1d1074138
--- /dev/null
+++ b/crypto/sm2.c
@@ -0,0 +1,397 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * SM2 asymmetric public-key algorithm
+ * as specified by OSCCA GM/T 0003.1-2012 -- 0003.5-2012 SM2 and
+ * described at https://tools.ietf.org/html/draft-shen-sm2-ecdsa-02
+ *
+ * Copyright (c) 2020, Alibaba Group.
+ * Copyright (c) 2026, Huawei.
+ *
+ * Reimplemented on the crypto_sig API with the kernel's native ECC
+ * library, based on the earlier MPI-based implementation.
+ */
+
+#include <linux/module.h>
+#include <linux/asn1_decoder.h>
+#include <linux/unaligned.h>
+#include <crypto/internal/ecc.h>
+#include <crypto/internal/sig.h>
+#include <crypto/ecdh.h>
+#include <crypto/sig.h>
+#include <crypto/sm3.h>
+#include "sm2signature.asn1.h"
+
+/* The default user id as specified in GM/T 0009-2012 */
+#define SM2_DEFAULT_USERID "1234567812345678"
+#define SM2_DEFAULT_USERID_LEN 16
+
+struct sm2_ctx {
+	const struct ecc_curve *curve;
+
+	bool pub_key_set;
+	u64 x[ECC_CURVE_SM2_P256_DIGITS]; /* pub key x and y coordinates */
+	u64 y[ECC_CURVE_SM2_P256_DIGITS];
+	struct ecc_point pub_key;
+};
+
+struct sm2_signature_ctx {
+	const struct ecc_curve *curve;
+	u64 r[ECC_CURVE_SM2_P256_DIGITS];
+	u64 s[ECC_CURVE_SM2_P256_DIGITS];
+};
+
+/*
+ * Get the r and s components of a signature from the DER-encoded data.
+ */
+static int sm2_get_signature_rs(u64 *dest, size_t hdrlen, unsigned char tag,
+				const void *value, size_t vlen,
+				unsigned int ndigits)
+{
+	size_t bufsize = ndigits * sizeof(u64);
+	const char *d = value;
+
+	if (!value || !vlen || vlen > bufsize + 1)
+		return -EINVAL;
+
+	/*
+	 * vlen may be 1 byte larger than bufsize due to a leading zero byte
+	 * (necessary if the most significant bit of the integer is set).
+	 */
+	if (vlen > bufsize) {
+		/* skip over leading zeros that make 'value' a positive int */
+		if (*d == 0) {
+			vlen -= 1;
+			d++;
+		} else {
+			return -EINVAL;
+		}
+	}
+
+	ecc_digits_from_bytes(d, vlen, dest, ndigits);
+
+	return 0;
+}
+
+int sm2_get_signature_r(void *context, size_t hdrlen, unsigned char tag,
+			const void *value, size_t vlen)
+{
+	struct sm2_signature_ctx *sig = context;
+
+	return sm2_get_signature_rs(sig->r, hdrlen, tag, value, vlen,
+				    sig->curve->g.ndigits);
+}
+
+int sm2_get_signature_s(void *context, size_t hdrlen, unsigned char tag,
+			const void *value, size_t vlen)
+{
+	struct sm2_signature_ctx *sig = context;
+
+	return sm2_get_signature_rs(sig->s, hdrlen, tag, value, vlen,
+				    sig->curve->g.ndigits);
+}
+
+/*
+ * Parse an uncompressed (RFC 5480 style) public key, the two
+ * coordinates of the curve point, into x and y.
+ */
+static int sm2_parse_pub_key(u64 *x, u64 *y, const void *key,
+			     unsigned int keylen, unsigned int ndigits)
+{
+	const unsigned char *d = key;
+	unsigned int digitlen;
+
+	if (keylen < 1 || ((keylen - 1) & 1) != 0)
+		return -EINVAL;
+
+	/* we only accept uncompressed format indicated by '4' */
+	if (d[0] != 4)
+		return -EINVAL;
+
+	digitlen = (keylen - 1) >> 1;
+	if (DIV_ROUND_UP(digitlen, sizeof(u64)) != ndigits)
+		return -EINVAL;
+
+	d++;
+
+	ecc_digits_from_bytes(d, digitlen, x, ndigits);
+	ecc_digits_from_bytes(&d[digitlen], digitlen, y, ndigits);
+
+	return 0;
+}
+
+static int _sm2_verify(struct sm2_ctx *ctx, u64 *hash,
+		       const u64 *r, const u64 *s)
+{
+	const struct ecc_curve *curve = ctx->curve;
+	unsigned int ndigits = curve->g.ndigits;
+	u64 t[ECC_CURVE_SM2_P256_DIGITS];
+	u64 x1[ECC_CURVE_SM2_P256_DIGITS];
+	u64 y1[ECC_CURVE_SM2_P256_DIGITS];
+	struct ecc_point res = ECC_POINT_INIT(x1, y1, ndigits);
+
+	/* r, s in [1, n-1] */
+	if (vli_is_zero(r, ndigits) || vli_cmp(r, curve->n, ndigits) >= 0 ||
+	    vli_is_zero(s, ndigits) || vli_cmp(s, curve->n, ndigits) >= 0)
+		return -EBADMSG;
+
+	/* t = (r + s) mod n, t == 0 */
+	vli_mod_add(t, r, s, curve->n, ndigits);
+	if (vli_is_zero(t, ndigits))
+		return -EBADMSG;
+
+	/* (x1, y1) = s*G + t*Q */
+	ecc_point_mult_shamir(&res, s, &curve->g, t, &ctx->pub_key, curve);
+
+	/* s*G + t*Q must not be the point at infinity (GM/T 0003.2) */
+	if (ecc_point_is_zero(&res))
+		return -EKEYREJECTED;
+
+	/* R = (e + x1) mod n; both operands may exceed the group order,
+	 * reduce them below n first as vli_mod_add() requires
+	 */
+	if (vli_cmp(hash, curve->n, ndigits) >= 0)
+		vli_sub(hash, hash, curve->n, ndigits);
+	if (vli_cmp(res.x, curve->n, ndigits) >= 0)
+		vli_sub(res.x, res.x, curve->n, ndigits);
+	vli_mod_add(t, hash, res.x, curve->n, ndigits);
+
+	/* check R == r */
+	if (!vli_cmp(t, r, ndigits))
+		return 0;
+
+	return -EKEYREJECTED;
+}
+
+/*
+ * Convert a vli into its big-endian byte representation.
+ */
+static void sm2_digits_to_be(u8 *out, const u64 *in, unsigned int ndigits)
+{
+	unsigned int i;
+
+	for (i = 0; i < ndigits; i++)
+		put_unaligned_be64(in[ndigits - 1 - i], out + 8 * i);
+}
+
+/*
+ * Hash a vli into the SM3 digest, with zero-padding to pbytes: the
+ * value is converted to big-endian, reduced to its minimal
+ * representation, and the fixed-width field left-padded with zeros
+ * (the least-significant pbytes bytes are taken should it be longer).
+ */
+static void sm2_z_digest_update_vli(struct sm3_ctx *sctx,
+				    const u64 *vli, unsigned int ndigits,
+				    unsigned int pbytes)
+{
+	static const unsigned char zero[ECC_MAX_BYTES];
+	u8 be[ECC_MAX_BYTES];
+	unsigned int nbytes = ndigits * sizeof(u64);
+	unsigned int off, len;
+
+	sm2_digits_to_be(be, vli, ndigits);
+
+	/* skip leading zero bytes to get the minimal representation */
+	for (off = 0; off < nbytes && !be[off]; off++)
+		;
+	len = nbytes - off;
+
+	if (len < pbytes) {
+		/* padding with zero */
+		sm3_update(sctx, zero, pbytes - len);
+	} else if (len > pbytes) {
+		/* take the least-significant pbytes bytes */
+		off = nbytes - pbytes;
+		len = pbytes;
+	}
+
+	sm3_update(sctx, be + off, len);
+}
+
+static void sm2_z_digest_update_point(struct sm3_ctx *sctx,
+				      const struct ecc_point *point,
+				      unsigned int pbytes)
+{
+	sm2_z_digest_update_vli(sctx, point->x, point->ndigits, pbytes);
+	sm2_z_digest_update_vli(sctx, point->y, point->ndigits, pbytes);
+}
+
+/*
+ * Compute ZA = H256(ENTLA | IDA | a | b | xG | yG | xA | yA) over the
+ * curve parameters and the public key (GM/T 0003.1, Annex A.2).
+ */
+static void sm2_z_digest(struct sm3_ctx *sctx,
+			 const struct ecc_curve *curve,
+			 const struct ecc_point *pub, u8 *za)
+{
+	unsigned int ndigits = curve->g.ndigits;
+	unsigned int pbytes = ndigits * sizeof(u64);
+	u8 entl[2];
+	unsigned int bits_len;
+
+	bits_len = SM2_DEFAULT_USERID_LEN * 8;
+	entl[0] = bits_len >> 8;
+	entl[1] = bits_len & 0xff;
+
+	/* ZA = H256(ENTLA | IDA | a | b | xG | yG | xA | yA) */
+	sm3_init(sctx);
+	sm3_update(sctx, entl, 2);
+	sm3_update(sctx, SM2_DEFAULT_USERID, SM2_DEFAULT_USERID_LEN);
+	sm2_z_digest_update_vli(sctx, curve->a, ndigits, pbytes);
+	sm2_z_digest_update_vli(sctx, curve->b, ndigits, pbytes);
+	sm2_z_digest_update_point(sctx, &curve->g, pbytes);
+	sm2_z_digest_update_point(sctx, pub, pbytes);
+	sm3_final(sctx, za);
+}
+
+/*
+ * Compute the SM2 digest e = SM3(ZA || m) over the message
+ * (GM/T 0003.2, section 6.2), as u64 digits.
+ */
+static void sm2_digest(struct sm2_ctx *ctx, const void *m, unsigned int mlen,
+		       u64 *e)
+{
+	const struct ecc_curve *curve = ctx->curve;
+	struct sm3_ctx sctx;
+	u8 za[SM3_DIGEST_SIZE];
+
+	sm2_z_digest(&sctx, curve, &ctx->pub_key, za);
+
+	sm3_init(&sctx);
+	sm3_update(&sctx, za, SM3_DIGEST_SIZE);
+	sm3_update(&sctx, m, mlen);
+	sm3_final(&sctx, za);
+
+	ecc_digits_from_bytes(za, SM3_DIGEST_SIZE, e, curve->g.ndigits);
+}
+
+/*
+ * Verify an SM2 signature over the given message.
+ */
+static int sm2_verify(struct crypto_sig *tfm,
+		      const void *src, unsigned int slen,
+		      const void *m, unsigned int mlen)
+{
+	struct sm2_ctx *ctx = crypto_sig_ctx(tfm);
+	struct sm2_signature_ctx sig_ctx = {
+		.curve = ctx->curve,
+	};
+	u64 hash[ECC_CURVE_SM2_P256_DIGITS];
+	int ret;
+
+	if (unlikely(!ctx->pub_key_set))
+		return -EINVAL;
+
+	ret = asn1_ber_decoder(&sm2signature_decoder, &sig_ctx, src, slen);
+	if (ret < 0)
+		return ret;
+
+	/* e = SM3(ZA || m) */
+	sm2_digest(ctx, m, mlen, hash);
+
+	return _sm2_verify(ctx, hash, sig_ctx.r, sig_ctx.s);
+}
+
+static int sm2_set_pub_key(struct crypto_sig *tfm, const void *key,
+			   unsigned int keylen)
+{
+	struct sm2_ctx *ctx = crypto_sig_ctx(tfm);
+	int ret;
+
+	ctx->pub_key_set = false;
+
+	ret = sm2_parse_pub_key(ctx->pub_key.x, ctx->pub_key.y, key, keylen,
+				ctx->curve->g.ndigits);
+	if (ret)
+		return ret;
+
+	ret = ecc_is_pubkey_valid_full(ctx->curve, &ctx->pub_key);
+
+	ctx->pub_key_set = ret == 0;
+
+	return ret;
+}
+
+static int sm2_init_tfm(struct crypto_sig *tfm)
+{
+	struct sm2_ctx *ctx = crypto_sig_ctx(tfm);
+
+	ctx->curve = ecc_get_curve(ECC_CURVE_SM2_P256);
+	if (!ctx->curve)
+		return -EINVAL;
+
+	ctx->pub_key = ECC_POINT_INIT(ctx->x, ctx->y,
+				      ctx->curve->g.ndigits);
+	return 0;
+}
+
+static void sm2_exit_tfm(struct crypto_sig *tfm)
+{
+	struct sm2_ctx *ctx = crypto_sig_ctx(tfm);
+
+	ctx->pub_key_set = false;
+}
+
+static unsigned int sm2_key_size(struct crypto_sig *tfm)
+{
+	struct sm2_ctx *ctx = crypto_sig_ctx(tfm);
+
+	return ctx->curve->nbits;
+}
+
+static unsigned int sm2_digest_size(struct crypto_sig *tfm)
+{
+	/*
+	 * SM2 is a data-signature algorithm: the message length is
+	 * unbounded (SM3 absorbs any input), so report "no limit"
+	 * rather than the size of the internal digest.  The keyctl
+	 * query ABI stores this in 16 bits, capping it at 65535
+	 * there; the kernel-internal paths do not consult it.
+	 */
+	return UINT_MAX;
+}
+
+static unsigned int sm2_max_size(struct crypto_sig *tfm)
+{
+	struct sm2_ctx *ctx = crypto_sig_ctx(tfm);
+
+	/* Worst case DER: a SEQUENCE of two INTEGERs, each carrying up to
+	 * ndigits*8 content bytes plus a possible leading zero, plus their
+	 * tag/length overhead and the SEQUENCE header.
+	 */
+	return 2 * (ctx->curve->g.ndigits << ECC_DIGITS_TO_BYTES_SHIFT) + 8;
+}
+
+static struct sig_alg sm2 = {
+	.verify = sm2_verify,
+	.set_pub_key = sm2_set_pub_key,
+	.key_size = sm2_key_size,
+	.digest_size = sm2_digest_size,
+	.max_size = sm2_max_size,
+	.init = sm2_init_tfm,
+	.exit = sm2_exit_tfm,
+	.base = {
+		.cra_name = "sm2",
+		.cra_driver_name = "sm2-generic",
+		.cra_priority = 100,
+		.cra_module = THIS_MODULE,
+		.cra_ctxsize = sizeof(struct sm2_ctx),
+	},
+};
+
+static int __init sm2_init(void)
+{
+	return crypto_register_sig(&sm2);
+}
+
+static void __exit sm2_exit(void)
+{
+	crypto_unregister_sig(&sm2);
+}
+
+subsys_initcall(sm2_init);
+module_exit(sm2_exit);
+
+MODULE_LICENSE("GPL");
+MODULE_DESCRIPTION("SM2 generic algorithm");
+MODULE_ALIAS_CRYPTO("sm2");
+MODULE_ALIAS_CRYPTO("sm2-generic");
diff --git a/crypto/sm2signature.asn1 b/crypto/sm2signature.asn1
new file mode 100644
index 000000000000..ab8c0b754d21
--- /dev/null
+++ b/crypto/sm2signature.asn1
@@ -0,0 +1,4 @@
+Sm2Signature ::= SEQUENCE {
+	sig_r	INTEGER ({ sm2_get_signature_r }),
+	sig_s	INTEGER ({ sm2_get_signature_s })
+}
diff --git a/crypto/testmgr.c b/crypto/testmgr.c
index 417977f12735..56284ba09c2a 100644
--- a/crypto/testmgr.c
+++ b/crypto/testmgr.c
@@ -5255,6 +5255,12 @@ static const struct alg_test_desc alg_test_descs[] = {
 		.suite = {
 			.hash = __VECS(sha512_tv_template)
 		}
+	}, {
+		.alg = "sm2",
+		.test = alg_test_sig,
+		.suite = {
+			.sig = __VECS(sm2_tv_template)
+		}
 	}, {
 		.alg = "sm3",
 		.generic_driver = "sm3-lib",
diff --git a/crypto/testmgr.h b/crypto/testmgr.h
index 14b0e1181b7b..3dc3af155dd5 100644
--- a/crypto/testmgr.h
+++ b/crypto/testmgr.h
@@ -5206,6 +5206,85 @@ static const struct hash_testvec hmac_streebog512_tv_template[] = {
 	},
 };
 
+/*
+ * SM2 test vectors (message and signature generated with OpenSSL,
+ * default user ID "1234567812345678").
+ */
+static const struct sig_testvec sm2_tv_template[] = {
+	{
+	.key =
+	"\x04\x63\x8f\xb2\xb7\x0a\x0c\x76\x41\x8e\xac\x90\x93\x5c\xe5\x2e"
+	"\xbf\xa0\x78\x58\x8b\xf5\x88\x01\xef\xdd\x18\x17\x70\x13\x81\x5d"
+	"\x0c\x1a\x96\x96\x4b\xb4\x23\x8b\xa9\xc3\x51\x88\x21\xfe\xf1\x9f"
+	"\x82\x96\xa5\x6b\x3b\x7b\x9a\x42\x30\x1b\x7c\xde\x06\xf9\xb9\xfe"
+	"\x05",
+	.key_len = 65,
+	.param_len = 0,
+	.m =
+	"\x54\x68\x65\x20\x71\x75\x69\x63\x6b\x20\x62\x72\x6f\x77\x6e\x20"
+	"\x66\x6f\x78\x20\x6a\x75\x6d\x70\x73\x20\x6f\x76\x65\x72\x20\x74"
+	"\x68\x65\x20\x6c\x61\x7a\x79\x20\x64\x6f\x67\x0a",
+	.m_size = 44,
+	.c =
+	"\x30\x45\x02\x20\x4c\x5c\x20\x67\x2b\x61\x9c\x97\x23\x44\xbf\x5e"
+	"\xe6\xd9\x62\x4e\xdd\xf1\xe1\x28\x59\x9b\x45\x2b\x21\xa2\x90\x0d"
+	"\x11\x54\xa2\x13\x02\x21\x00\xec\xb5\xd5\x48\xbb\xee\x93\x07\xcb"
+	"\x92\x19\x95\x17\xad\x07\xe4\xfd\xef\x27\x95\xd8\xca\x68\x7c\x30"
+	"\x54\x94\x65\xf5\x16\xb2\xa5",
+	.c_size = 71,
+	.algo = OID_SM2_with_SM3,
+	.public_key_vec = true,
+	},
+	{
+	.key =
+	"\x04\x2f\x86\x62\xae\x56\xf2\xfd\x32\xaa\xa5\x44\x9d\xea\x2f\x3c"
+	"\x8a\x33\x1e\x16\x9e\x6a\x32\x2b\x99\x08\x8a\x46\x7f\x97\xa0\xe4"
+	"\xaf\xca\xbf\xe0\xa9\xce\x0a\xb5\x49\x1f\x00\x00\x2d\xbb\xdd\x45"
+	"\x68\x46\xf6\xd4\xce\xda\xd9\x5d\x93\x5d\x96\x8b\xbb\x7b\xe4\xd5"
+	"\x08",
+	.key_len = 65,
+	.param_len = 0,
+	.m =
+	"\x6b\x65\x72\x6e\x65\x6c\x20\x73\x6d\x32\x20\x73\x65\x6c\x66\x74"
+	"\x65\x73\x74\x0a",
+	.m_size = 20,
+	.c =
+	"\x30\x46\x02\x21\x00\xfc\x42\x4f\xd0\x0f\x4e\xbe\x84\x45\xcb\x13"
+	"\x62\x99\x25\x9f\x97\x89\xc1\x0e\x36\xc3\xcb\x82\x5f\x0b\x91\x4e"
+	"\x9c\x1c\xf5\x94\x51\x02\x21\x00\xb2\xf8\x4d\x1f\xa4\xa7\x9d\x42"
+	"\xe4\x58\xec\x2e\x96\xb2\x9e\x9b\x64\x22\x19\x7f\x50\xcd\x2d\x9c"
+	"\x4a\x9b\x29\xe4\xf4\xb0\xdb\x11",
+	.c_size = 72,
+	.algo = OID_SM2_with_SM3,
+	.public_key_vec = true,
+	},
+	{ /* Invalid signature: one byte of s tampered */
+	.key =
+	"\x04\x63\x8f\xb2\xb7\x0a\x0c\x76\x41\x8e\xac\x90\x93\x5c\xe5\x2e"
+	"\xbf\xa0\x78\x58\x8b\xf5\x88\x01\xef\xdd\x18\x17\x70\x13\x81\x5d"
+	"\x0c\x1a\x96\x96\x4b\xb4\x23\x8b\xa9\xc3\x51\x88\x21\xfe\xf1\x9f"
+	"\x82\x96\xa5\x6b\x3b\x7b\x9a\x42\x30\x1b\x7c\xde\x06\xf9\xb9\xfe"
+	"\x05",
+	.key_len = 65,
+	.param_len = 0,
+	.m =
+	"\x54\x68\x65\x20\x71\x75\x69\x63\x6b\x20\x62\x72\x6f\x77\x6e\x20"
+	"\x66\x6f\x78\x20\x6a\x75\x6d\x70\x73\x20\x6f\x76\x65\x72\x20\x74"
+	"\x68\x65\x20\x6c\x61\x7a\x79\x20\x64\x6f\x67\x0a",
+	.m_size = 44,
+	.c =
+	"\x30\x45\x02\x20\x4c\x5c\x20\x67\x2b\x61\x9c\x97\x23\x44\xbf\x5e"
+	"\xe6\xd9\x62\x4e\xdd\xf1\xe1\x28\x59\x9b\x45\x2b\x21\xa2\x90\x0d"
+	"\x11\x54\xa2\x13\x02\x21\x00\xec\xb5\xd5\x48\xbb\xee\x93\x07\xcb"
+	"\x92\x19\x95\x16\xad\x07\xe4\xfd\xef\x27\x95\xd8\xca\x68\x7c\x30"
+	"\x54\x94\x65\xf5\x16\xb2\xa5",
+	.c_size = 71,
+	.algo = OID_SM2_with_SM3,
+	.verify_error = -EKEYREJECTED,
+	.public_key_vec = true,
+	},
+};
+
 /* Example vectors below taken from
  * http://www.oscca.gov.cn/UpFile/20101222141857786.pdf
  *
-- 
2.43.0

