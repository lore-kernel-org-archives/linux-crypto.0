Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796150860;
	b=ZO0CSItwtb63AH2mwMo+gMsBFNd+xbsIS8Lhwr9J191yogvu2Zp45CFjvxWvp0eQxEuf
	 y+CihQAC3cRsWiukjWHVWjzmMfppyVwel/8rPvx/6hQDEbuc6HuU1ienGvfHDM8ba+Hw7
	 AUV7+13PfnCW4tjl1sKOoXxqZCcGZ+Dxs44U/ebYe4IWJU4l1aJHZwiJ6bQiMPoEC0Gqj
	 5pSNpJg9pS2/F+d37VaU/WcEFnSwKrErS3t+dBfxr4CoOoPBen2AGmMBIdJbzPXFfPBJU
	 GAgDiU8zv4ZcD1AeSVvTRNyA5ac89jvqwoUmxKqqAj17bVihNXst9ur3J0I1eLCJ50A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150860;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=rvAJSWZBRIpDnrUn21f9q5R1/mJ1G7psaYPQgc68uqs=;
	b=ebLZybCRE5OiLqF8ANmiUZ91OZwxybJCoKMALZqIw3BO/+f1UqoTQNcc1u0Zp0pgr6/r
	 imSubK3rdsZm4+jkL+C70U8R2PCJ4VXVk/1kFmRG5Iw9DLMhj8sL6EcM+iUuPDtlspz0f
	 v3xyRJXI20I9l4YjdiCrTcNEXpiZm+hIbLV/a7E+XVBl2kNSC2zuo6V38X/NTR64NrbOg
	 0O+7X+9MMiLoUBG/+zHYIFJ1Sy/1BeJgsIRdSy+pNBcQ3QoFzUlqGzlj2Lv+z+XrbrVvz
	 GZ31vVitUtReBaDCsUfWst7PXizoCNXOKFo5wj/3vJ66qJX1GBPvQo8IMFsba3sSmRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=biBDewrh;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7004606A32E
	for <linux-crypto@vger.kernel.org>; Tue,  1 Dec 2026 18:47:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7004606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=biBDewrh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796150860;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rvAJSWZBRIpDnrUn21f9q5R1/mJ1G7psaYPQgc68uqs=;
	b=biBDewrhd7go1yAXLElscr3vR5fLQYPD5Jvg8k01RtZ34hAbH4NOYTL/AMCJ0eLKqbXoRC
	u1jrKvwNZRshLqEAGotGM8ckhMEqRbi17HtvlGWD10KzqyelNkSLJa4iJFOKo9c0Z50Xq9
	LOkW4w+Po19E0iSPWb9aBShQQFysXBo=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-440-Bv7dV_wxPue6R4yaRlUsUg-1; Tue,
 1 Dec 2026 18:47:36 +0000
X-MC-Unique: Bv7dV_wxPue6R4yaRlUsUg-1
X-Mimecast-MFC-AGG-ID: Bv7dV_wxPue6R4yaRlUsUg_1796150855
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 50B4919775A1;
	Tue,  1 Dec 2026 18:47:35 +0000 (UTC)
Received: from thuth-p1g4.redhat.corp (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 9D7801955E72;
	Tue,  1 Dec 2026 18:47:33 +0000 (UTC)
From: Thomas Huth <thuth@redhat.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	linux-crypto@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Biggers <ebiggers@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 4/4] crypto: Add back the lost FIPS key length check to the hmac(sha512) algorithm
Date: Tue,  1 Dec 2026 19:47:22 +0100
Message-ID: <20261201184722.887139-5-thuth@redhat.com>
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
check got lost when the hmac(sha512) algorithm was implemented via
libcrypto. Thus add the key length check to the crypto/sh512.c file,
too, to be compliant again with the FIPS requirements.

Fixes: 469acaa12502e ("crypto: sha512 - Replace sha512_generic with wrapper around SHA-512 library")
Signed-off-by: Thomas Huth <thuth@redhat.com>
---
 crypto/sha512.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/crypto/sha512.c b/crypto/sha512.c
index d320fe53913fa..4551f4bd31830 100644
--- a/crypto/sha512.c
+++ b/crypto/sha512.c
@@ -9,6 +9,7 @@
  */
 #include <crypto/internal/hash.h>
 #include <crypto/sha2.h>
+#include <linux/fips.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
 
@@ -193,6 +194,9 @@ static int crypto_sha512_import_core(struct shash_desc *desc, const void *in)
 static int crypto_hmac_sha384_setkey(struct crypto_shash *tfm,
 				     const u8 *raw_key, unsigned int keylen)
 {
+	if (fips_hmac_keylen_disallowed(keylen))
+		return -EINVAL;
+
 	hmac_sha384_preparekey(HMAC_SHA384_KEY(tfm), raw_key, keylen);
 	return 0;
 }
@@ -260,6 +264,9 @@ static int crypto_hmac_sha384_import_core(struct shash_desc *desc,
 static int crypto_hmac_sha512_setkey(struct crypto_shash *tfm,
 				     const u8 *raw_key, unsigned int keylen)
 {
+	if (fips_hmac_keylen_disallowed(keylen))
+		return -EINVAL;
+
 	hmac_sha512_preparekey(HMAC_SHA512_KEY(tfm), raw_key, keylen);
 	return 0;
 }
-- 
2.56.1

