Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632899;
	b=mPmUNpRRqsvr/A/1C1Re+xWGFALXOlVNqAthtUmPwzaiCCazIGpp7p0fcuk34fDYqSfw
	 947A/Bx5mYdW/zbfMyM21fZKIMY/aRu9DOXm18YOHbTei8ZHFMgG/tGIOE188XK5VEs8V
	 4mTr7MJ2JbtGUMvyIJO1/mhPzbCxhTTcpAu9gQHnT1KgvDiCY+xlAHWEFsCMKKCNrMpuN
	 RgaGKe1HuiiwlAJmb7QONoLIuAYINCNy8MqGymYwMBo0XZj+bAWAXJ4S9io9IyIyhfDwn
	 /QkBOaaS7mvCh+52c6hZS+cXq/IoLFo6qhigpT0V1WRgKaf0jWLTPFCV9oTtPohTQxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632899;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=ebm79gbvqUJJlg2dQCL2d9P+TEv3k99hUKqFWdXZjTU=;
	b=1ZKheGBsRibuCJ38CcS125rkKAeGXL/zuYU6FyGKfEOPY2aPOrigwXZ0ttMaGlSto6Si
	 +NZ91H/vb5zqM0fyT7LezmKW2JQm+SytvwRUaRIPjUOHisvi85XBqOO1tZALWe9wq5amW
	 yRpSbhsw2GIpybC/2YK7q9TBh/R6h1YlmcowKUAFpC18160XWAYVPSadNYsTcLmux0wyG
	 1C4KC+VvynU9jVQ6wmLOAL+PTaYIjrNRNbYROvzAunY5dZDUavaZDTmB7/1nsvZzrbAEZ
	 ay1Bf9MBqhia+puHumiPowA8tEmpf9ZYpc2Kp8sT/im/sy0x9CuyRXpzbkpbwtyLirw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=WpetUrNy;
	arc=none smtp.remote-ip=113.46.200.227
Received: from canpmsgout12.his.huawei.com (canpmsgout12.his.huawei.com [113.46.200.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8558E606A32D;
	Mon,  7 Dec 2026 08:41:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8558E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=WpetUrNy
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=ebm79gbvqUJJlg2dQCL2d9P+TEv3k99hUKqFWdXZjTU=;
	b=WpetUrNyCjEjw/x5lfqS1mOh7+nGoZwZe6ewtwK+trtyO7Mx/6JsYGjC0d5NklyT8it4gzIHy
	w0oyrMn+csVxzY2xjZUGhG03iI8Uvi/H5j4Si+l7T+kSV2marnGyESOaG5Pl/htyzwYX3WaLINL
	k4rEN8uLc6/k71JYOAezTTw=
Received: from mail.maildlp.com (unknown [172.19.163.127])
	by canpmsgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jjbCp3gtdznTZM;
	Mon,  7 Dec 2026 16:40:54 +0800 (CST)
Received: from whupemk300004.china.huawei.com (unknown [7.152.185.168])
	by mail.maildlp.com (Postfix) with ESMTPS id 8CB6040561;
	Mon,  7 Dec 2026 16:41:36 +0800 (CST)
Received: from huawei.com (10.67.174.33) by whupemk300004.china.huawei.com
 (7.152.185.168) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 7 Dec
 2026 16:41:35 +0800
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
Subject: [PATCH RFC 3/3] KEYS: asymmetric: integrate SM2 into the certificate verification path
Date: Mon, 7 Dec 2026 16:58:24 +0800
Message-ID: <20261207085825.2864756-4-gubowen5@huawei.com>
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

Wire the SM2 sig_alg into asymmetric_keys the way the removal commit
46b3ff73afc8 ("crypto: sm2 - Remove sm2 algorithm") asked for: the
the signature is declared a data-signature algorithm
(sig->algo_takes_data),
so x509_get_sig_params() passes the raw TBS down and the
driver computes
ZA and e = SM3(ZA || m) itself. No asymmetric_keys caller carries SM2
special cases any more.

The X.509 and PKCS#7 parsers accept SM2 again: OID_SM2_with_SM3 as the
signature algorithm, and OID_sm2 both directly and as an
id_ecPublicKey parameter. public_key.c maps "sm2" to the raw encoding;
the hash label arrives as "sm3" from the X.509 parser (and from the
PKCS#7 digest algorithm) and as "none" from PKCS#7 for data-signature
algorithms without authenticated attributes, and keyctl relays the
label the user supplies -- both spellings are accepted.

Two robustness details on the shared paths:

- crypto_alloc_sig() failures are mapped from -ENOENT (algorithm not
  available, e.g. its module cannot be loaded) to -ENOPKG, the same
  mapping pkcs7_digest() applies to its shash allocation, so an
  unavailable algorithm surfaces as an unsupported signature instead
  of a hard error;

- pkcs7_get_digest() explicitly refuses data-signature algorithms:
  there is no intermediate digest to report, and the intermediate
  buffer would hold the authenticated-attribute blob, with an
  attacker-controlled length.  As with ML-DSA (see the TODO there),
  IMA's d-modsig template field therefore does not work for SM2
  module signatures; measurement templates without it are unaffected,
  and the signatures themselves verify.

IMA/EVM xattr signatures (digsig_asymmetric) are deliberately not
wired up: those signatures are made over the file digest, but a
data-signature algorithm digests whatever it is handed, so the
semantics need an IMA-side decision first. ML-DSA is not wired up
there either. Module-style appended signatures (modsig) verify: the
signature is taken over the file content.

Signed-off-by: Gu Bowen <gubowen5@huawei.com>
---
 crypto/asymmetric_keys/pkcs7_parser.c     |  5 +++++
 crypto/asymmetric_keys/pkcs7_verify.c     | 10 +++++++++
 crypto/asymmetric_keys/public_key.c       | 27 +++++++++++++++++++++--
 crypto/asymmetric_keys/x509_cert_parser.c | 17 ++++++++++++++
 4 files changed, 57 insertions(+), 2 deletions(-)

diff --git a/crypto/asymmetric_keys/pkcs7_parser.c b/crypto/asymmetric_keys/pkcs7_parser.c
index 7f00e45a33cf..4ef1e1721954 100644
--- a/crypto/asymmetric_keys/pkcs7_parser.c
+++ b/crypto/asymmetric_keys/pkcs7_parser.c
@@ -317,6 +317,11 @@ int pkcs7_sig_note_pkey_algo(void *context, size_t hdrlen,
 		ctx->sinfo->sig->pkey_algo = "ecrdsa";
 		ctx->sinfo->sig->encoding = "raw";
 		break;
+	case OID_SM2_with_SM3:
+		ctx->sinfo->sig->pkey_algo = "sm2";
+		ctx->sinfo->sig->encoding = "raw";
+		ctx->sinfo->sig->algo_takes_data = true;
+		break;
 	case OID_id_ml_dsa_44:
 		ctx->sinfo->sig->pkey_algo = "mldsa44";
 		ctx->sinfo->sig->encoding = "raw";
diff --git a/crypto/asymmetric_keys/pkcs7_verify.c b/crypto/asymmetric_keys/pkcs7_verify.c
index 474e2c1ae21b..0126f33a9cbf 100644
--- a/crypto/asymmetric_keys/pkcs7_verify.c
+++ b/crypto/asymmetric_keys/pkcs7_verify.c
@@ -150,6 +150,16 @@ int pkcs7_get_digest(struct pkcs7_message *pkcs7, const u8 **buf, u32 *len,
 	ret = pkcs7_digest(pkcs7, sinfo);
 	if (ret)
 		return ret;
+	if (sinfo->sig->algo_takes_data) {
+		/* Data-signature algorithms sign the raw message (or the
+		 * authenticated attributes) and digest it internally;
+		 * there is no intermediate digest to report.  The
+		 * intermediate buffer would hold the attribute blob,
+		 * with an attacker-controlled length, so refuse rather
+		 * than hand it out.
+		 */
+		return -EINVAL;
+	}
 	if (!sinfo->sig->m_free) {
 		pr_notice_once("%s: No digest available\n", __func__);
 		return -EINVAL; /* TODO: MLDSA doesn't necessarily calculate an
diff --git a/crypto/asymmetric_keys/public_key.c b/crypto/asymmetric_keys/public_key.c
index d71747d93b2c..ce18df8ea0dd 100644
--- a/crypto/asymmetric_keys/public_key.c
+++ b/crypto/asymmetric_keys/public_key.c
@@ -134,6 +134,22 @@ software_key_determine_akcipher(const struct public_key *pkey,
 		n = snprintf(alg_name, CRYPTO_MAX_ALG_NAME, "%s(%s)",
 			     encoding, pkey->pkey_algo);
 		return n >= CRYPTO_MAX_ALG_NAME ? -EINVAL : 0;
+	} else if (strcmp(pkey->pkey_algo, "sm2") == 0) {
+		if (strcmp(encoding, "raw") != 0)
+			return -EINVAL;
+		/*
+		 * SM2 takes the raw message and digests it itself
+		 * (SM3 over ZA || m), so the hash is fixed.  The label
+		 * arrives as "sm3" from the X.509 parser (and from the
+		 * PKCS#7 digest algorithm) and as "none" from PKCS#7 for
+		 * data-signature algorithms without authenticated
+		 * attributes; keyctl relays the label the user supplies.
+		 */
+		if (!hash_algo)
+			return -EINVAL;
+		if (strcmp(hash_algo, "sm3") != 0 &&
+		    strcmp(hash_algo, "none") != 0)
+			return -EINVAL;
 	} else if (strcmp(pkey->pkey_algo, "ecrdsa") == 0) {
 		if (strcmp(encoding, "raw") != 0)
 			return -EINVAL;
@@ -412,8 +428,15 @@ int public_key_verify_signature(const struct public_key *pkey,
 		return ret;
 
 	tfm = crypto_alloc_sig(alg_name, 0, 0);
-	if (IS_ERR(tfm))
-		return PTR_ERR(tfm);
+	if (IS_ERR(tfm)) {
+		/* Map "algorithm not available" (e.g. module not loadable)
+		 * to "not supported", so callers treat it as an unsupported
+		 * signature rather than a hard error -- the same mapping
+		 * pkcs7_digest() applies to its shash allocation.
+		 */
+		ret = PTR_ERR(tfm);
+		return ret == -ENOENT ? -ENOPKG : ret;
+	}
 
 	key = kmalloc(pkey->keylen + sizeof(u32) * 2 + pkey->paramlen,
 		      GFP_KERNEL);
diff --git a/crypto/asymmetric_keys/x509_cert_parser.c b/crypto/asymmetric_keys/x509_cert_parser.c
index bfd10f0195e0..023de70aa1ea 100644
--- a/crypto/asymmetric_keys/x509_cert_parser.c
+++ b/crypto/asymmetric_keys/x509_cert_parser.c
@@ -257,6 +257,10 @@ int x509_note_sig_algo(void *context, size_t hdrlen, unsigned char tag,
 	case OID_gost2012Signature512:
 		ctx->cert->sig->hash_algo = "streebog512";
 		goto ecrdsa;
+
+	case OID_SM2_with_SM3:
+		ctx->cert->sig->hash_algo = "sm3";
+		goto sm2;
 	case OID_id_ml_dsa_44:
 		ctx->cert->sig->pkey_algo = "mldsa44";
 		goto ml_dsa;
@@ -278,6 +282,12 @@ int x509_note_sig_algo(void *context, size_t hdrlen, unsigned char tag,
 	ctx->cert->sig->encoding = "raw";
 	ctx->sig_algo = ctx->last_oid;
 	return 0;
+sm2:
+	ctx->cert->sig->pkey_algo = "sm2";
+	ctx->cert->sig->algo_takes_data = true;
+	ctx->cert->sig->encoding = "raw";
+	ctx->sig_algo = ctx->last_oid;
+	return 0;
 ecdsa:
 	ctx->cert->sig->pkey_algo = "ecdsa";
 	ctx->cert->sig->encoding = "x962";
@@ -315,6 +325,7 @@ int x509_note_signature(void *context, size_t hdrlen,
 
 	if (strcmp(ctx->cert->sig->pkey_algo, "rsa") == 0 ||
 	    strcmp(ctx->cert->sig->pkey_algo, "ecrdsa") == 0 ||
+	    strcmp(ctx->cert->sig->pkey_algo, "sm2") == 0 ||
 	    strcmp(ctx->cert->sig->pkey_algo, "ecdsa") == 0 ||
 	    strncmp(ctx->cert->sig->pkey_algo, "mldsa", 5) == 0) {
 		/* Discard the BIT STRING metadata */
@@ -519,11 +530,17 @@ int x509_extract_key_data(void *context, size_t hdrlen,
 	case OID_gost2012PKey512:
 		ctx->cert->pub->pkey_algo = "ecrdsa";
 		break;
+	case OID_sm2:
+		ctx->cert->pub->pkey_algo = "sm2";
+		break;
 	case OID_id_ecPublicKey:
 		if (parse_OID(ctx->params, ctx->params_size, &oid) != 0)
 			return -EBADMSG;
 
 		switch (oid) {
+		case OID_sm2:
+			ctx->cert->pub->pkey_algo = "sm2";
+			break;
 		case OID_id_prime192v1:
 			ctx->cert->pub->pkey_algo = "ecdsa-nist-p192";
 			break;
-- 
2.43.0

