Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796150859;
	b=GLeSpOzlOx2OZ3+fuWHxwya0TDvyT2rB79gIdxWHKMvTNLjlznDhuRgkt1U88p7zaRmE
	 xSKc4Z9xl8w6QS9Idi0rgo0Vqv78dmWAtSfqrlUwQCSXUuTTbxl5v35z1NlzSMN6cYJ6f
	 a3ILctmQ24l0+o/6fk4bOSIT+HYqWOq7Da9JKngeWne8VEeHdwoaasj0eCKtXhiqJsJ+z
	 wTlbm7sb4WGIYIzu7YdGKGo3JnUZLD36xt2OlYUzIt+BWsOJJgYKoZDEDr1TVHkj+PVoh
	 fxuvotjs1kO5QrsR/iSTYE6u4kMHue9xI3HAHebxiYQOgt9sUKZ8wLScKKQw95Oz7CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150859;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=PjpECdt38lNU131p2A4wrxk2QyDB9r3kk67rOtWhZRA=;
	b=uS2C6pil1Fb+TRuKzC76qyjeAySRYN4qsNpA4cOR2b1cYYB459IjruymY09s44RU08Rz
	 LJwH5SyXDnpt6Ly0yumzi+X6HFr3ZSXEwL1tDjk8DkFDWQ3YWa2R87D8PXZAF20BGk+oh
	 fljVlOV1GOvIlmh9DCM9bEGqEYuXcgrB8G/DaJYMqSIsc1uqhNBFLtEr9We/NKIvSPxHf
	 OPzlxw8CTwDGeio5CwG5e7yjeONs4voxnhHliCOFNkURjHVjfkWLK8jyiWGfsO9cE81YN
	 nUn3nJ39hjZujrr3dmqvzIeACLO6xXt3BeI0UFQltihWEBLBUC9yljIUmywh+Hx2jDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NEA7bvzv;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76F03606A339
	for <linux-crypto@vger.kernel.org>; Tue,  1 Dec 2026 18:47:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76F03606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NEA7bvzv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796150858;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PjpECdt38lNU131p2A4wrxk2QyDB9r3kk67rOtWhZRA=;
	b=NEA7bvzvqcmSYs9Zl5dAgsOCQn+BtIbYrtulesaeAJYAwaotOF4psPYPIgjNGr9yNCvbh0
	VttN/4KSjIKfeLPkENOUGyMhgRK1oQaOdBexadvwNaoKgGDwoI+j18k5YvtO1DMF7v0QVO
	ww6JjyBF8tOB+4+EfjZ40XyyahtijkM=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-114-cPpcIbNRNTKWyiJehok_BQ-1; Tue,
 1 Dec 2026 18:47:32 +0000
X-MC-Unique: cPpcIbNRNTKWyiJehok_BQ-1
X-Mimecast-MFC-AGG-ID: cPpcIbNRNTKWyiJehok_BQ_1796150851
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id B073C1977318;
	Tue,  1 Dec 2026 18:47:30 +0000 (UTC)
Received: from thuth-p1g4.redhat.corp (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id D486D1955E72;
	Tue,  1 Dec 2026 18:47:28 +0000 (UTC)
From: Thomas Huth <thuth@redhat.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	linux-crypto@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Biggers <ebiggers@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/4] crypto: Add back the lost FIPS key length check to the hmac(sha1) algorithm
Date: Tue,  1 Dec 2026 19:47:20 +0100
Message-ID: <20261201184722.887139-3-thuth@redhat.com>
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
check got lost when the hmac(sha1) algorithm was implemented via
libcrypto. Thus add the key length check to the crypto/sha1.c file, too,
to be compliant again with the FIPS requirements.

Fixes: 8bc79ab67d78e ("crypto: sha1 - Wrap library and add HMAC support")
Signed-off-by: Thomas Huth <thuth@redhat.com>
---
 crypto/sha1.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/crypto/sha1.c b/crypto/sha1.c
index 4fbf61cf03709..83eb405f011f0 100644
--- a/crypto/sha1.c
+++ b/crypto/sha1.c
@@ -9,6 +9,7 @@
  */
 #include <crypto/internal/hash.h>
 #include <crypto/sha1.h>
+#include <linux/fips.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
 
@@ -122,6 +123,9 @@ static int crypto_sha1_import_core(struct shash_desc *desc, const void *in)
 static int crypto_hmac_sha1_setkey(struct crypto_shash *tfm,
 				   const u8 *raw_key, unsigned int keylen)
 {
+	if (fips_hmac_keylen_disallowed(keylen))
+		return -EINVAL;
+
 	hmac_sha1_preparekey(HMAC_SHA1_KEY(tfm), raw_key, keylen);
 	return 0;
 }
-- 
2.56.1

