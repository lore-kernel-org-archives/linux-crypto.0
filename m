Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796150860;
	b=nhfBg0OXI7KNTIpnaGWdUxgKveGcvqHzNFxzMwyFaJ/ZW5SI2acCRjooxi5uB/ldckVb
	 Y4oK4tPqt5+cPOLCQhGtO2VFjxl4XaD0tgcP0Myz+rx/1sxkUdHwQO3Ol3ZEpyjKBZcUN
	 9FaaV676zMUuaLA950cLvCroKrLDgtXWX1v5pFH4M8ZLCAy0DswHJb/1OJWhYYkBDgk3/
	 Mo8SmAGnQjt6FJTLO6WzoUgQoR/TjN24YBYeurV9IQW+KR+7GMw5I9fenEdfdz39RGavj
	 EGVY/+VlhatC1A7uiEBXLVEwDzh8Dw1p73vFnMnN5DWBQe6/L00lyX7M5H62gxleIrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150860;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=umFl9bqK6BRuUsybt617BqGW+rNEUJinIMLSZS+IVjo=;
	b=qav3IFusXizfZHq4go2AHknl++cML5V9Q1Y4w7sySz5DdIKcIwVvwcU8JV78wVGQHDXy
	 mclFUmWjSKgWkDFPpMH1p5J/OFuijUPGnjP0ukW5bZkcqe7o3UDEBJAe8WItIY50aAukq
	 z9EvP8oOavpRN2DBjvTr06Eh8eiNYoyoJdykYVuplZ6yd6oa8IDMaPjmftBqd5PHR9Nnn
	 Ng6cs/BS2GwsuhHYNc4igaIVXsaTYrnM+hw/q23rA9zVDVaShVhIXWsKHXsTU6XELCnt3
	 FVt8F5KasYMGFuJTssmLygDTFDEx0QGytSW+TusG8tPeY++HkUKH1OKOnUJiIoeZVAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SWXLy7wX;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7035606A339
	for <linux-crypto@vger.kernel.org>; Tue,  1 Dec 2026 18:47:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7035606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SWXLy7wX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796150860;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=umFl9bqK6BRuUsybt617BqGW+rNEUJinIMLSZS+IVjo=;
	b=SWXLy7wXn+BIXpRszmn/LRC4Aez08L90G6EywB3n6qpLnlevQvldw9dTlv/Uqionym4FJG
	2cyqC01Uh4mM/xOfU6qPebWJQFGRJIhet6JXiuqQFHk4/GwqK+NjtiPxlMdynskxMmpbd/
	7jnkSOOaYByCeKl21x4lQEflCFYCoaU=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-658-WHO2Tv3LODqLPXvilEB34w-1; Tue,
 1 Dec 2026 18:47:34 +0000
X-MC-Unique: WHO2Tv3LODqLPXvilEB34w-1
X-Mimecast-MFC-AGG-ID: WHO2Tv3LODqLPXvilEB34w_1796150853
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 398F41933E86;
	Tue,  1 Dec 2026 18:47:33 +0000 (UTC)
Received: from thuth-p1g4.redhat.corp (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 6C6651955E72;
	Tue,  1 Dec 2026 18:47:30 +0000 (UTC)
From: Thomas Huth <thuth@redhat.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	linux-crypto@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Biggers <ebiggers@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/4] crypto: Add back the lost FIPS key length check to the hmac(sha256) algorithm
Date: Tue,  1 Dec 2026 19:47:21 +0100
Message-ID: <20261201184722.887139-4-thuth@redhat.com>
In-Reply-To: <20261201184722.887139-1-thuth@redhat.com>
References: <20261201184722.887139-1-thuth@redhat.com>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12

The generic code in hmac_setkey() in crypto/hmac.c correctly rejects
keys with less than 112 bits in FIPS-compliance mode. However, this
check got lost when the hmac(sha256) algorithm was implemented via
libcrypto. Thus add the key length check to the crypto/sha256.c file,
too, to be compliant again with the FIPS requirements.

Fixes: e0cd371691038 ("crypto: sha256 - Wrap library and add HMAC support")
Signed-off-by: Thomas Huth <thuth@redhat.com>
---
 crypto/sha256.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/crypto/sha256.c b/crypto/sha256.c
index fb81defe084c6..a27fc5ca1f92d 100644
--- a/crypto/sha256.c
+++ b/crypto/sha256.c
@@ -10,6 +10,7 @@
  */
 #include <crypto/internal/hash.h>
 #include <crypto/sha2.h>
+#include <linux/fips.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
 
@@ -187,6 +188,9 @@ static int crypto_sha256_import_core(struct shash_desc *desc, const void *in)
 static int crypto_hmac_sha224_setkey(struct crypto_shash *tfm,
 				     const u8 *raw_key, unsigned int keylen)
 {
+	if (fips_hmac_keylen_disallowed(keylen))
+		return -EINVAL;
+
 	hmac_sha224_preparekey(HMAC_SHA224_KEY(tfm), raw_key, keylen);
 	return 0;
 }
@@ -254,6 +258,9 @@ static int crypto_hmac_sha224_import_core(struct shash_desc *desc,
 static int crypto_hmac_sha256_setkey(struct crypto_shash *tfm,
 				     const u8 *raw_key, unsigned int keylen)
 {
+	if (fips_hmac_keylen_disallowed(keylen))
+		return -EINVAL;
+
 	hmac_sha256_preparekey(HMAC_SHA256_KEY(tfm), raw_key, keylen);
 	return 0;
 }
-- 
2.56.1

