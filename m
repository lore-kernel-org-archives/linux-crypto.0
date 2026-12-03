Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290411;
	b=tJhZ0wdLkZ4thVhLAQp2PvuKNvncwVAfe3nXu9ZZbreIAg26zkk/+SLrY6Yz4ELawTaa
	 hzhJWiBbBo5Fvu4DwKkBPCGUAqAaIE3j+TNJzFIsecXietK/VMgkdwcPMuhe9Pc+MsoYq
	 xmiCPYNqvzNCViQQobhFWReCJOjjQaLRwRv/FhaxVoJAW1sz+h2sZ40MGIytov4euq9Me
	 nN+8NfTr+OdVGCrXI54de4zrE0QKIXPB066+Lm/+CDwKNYJbjPbVpQmjaGPLrQqdc3nqh
	 k8B2uOryuaUNKKFPy6w0sNnkRpq68ZR3Pc8ZaC1o9nML7TXpVncsjjTAtg8irtZM0mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290411;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=M+GprWI8MpnOgUVKMspIgkhA7z1edp4wU/MpZ9GCenk=;
	b=DEMiOy78oeW+D0XtgsdCYxAbEolDCq3ZhEWq17t7oJPK0KibM7PFWOF2M+3EMou8Uihv
	 sCmu/iiFAN25rORiVE5i8ZYcE8zv/Tr0pAedMRYUvs2EbZ90hTvlW5BCgYgK7NdC+ASyY
	 DLzKi41DXzEBQHNc+kVA2ojARbbYO8LB/V3A12kj4sVOGtG/voAnzIwMpsLLTSQ8YLWtP
	 1btdFD0CHf3YPebXJZjbSD0jz8myu5xKBAQenWVQem3SPn1iCuSwI9IJTUwiI6bL1fd3e
	 L3Tzo58R1W0BXE3NnSxQfrLbV7EpWRV0MgiwxLZNgyf9ljLO1ojUUY9W79+d+5hkO8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dM+q5Khh;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDAE1606A338
	for <linux-crypto@vger.kernel.org>; Thu,  3 Dec 2026 09:33:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDAE1606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dM+q5Khh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796290410;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=M+GprWI8MpnOgUVKMspIgkhA7z1edp4wU/MpZ9GCenk=;
	b=dM+q5KhhkO8xo8OsrgYcBYVa14Eotfv/IXXyX4ZT3/Ps6Txh3Ep3IfqYXtGhZuY7ypErE7
	gUt+nvh+EqX0YAYl0O19sihi29bki6J6z7WtoM3cVaS5XPjhfhDv1WIafzFCQqRNcRezPw
	8h6M976kwTr6YuOSLFFgWaR4VdKw8fg=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-515-ghjegNwbOeSBgZdB9OmBUQ-1; Thu,
 3 Dec 2026 09:33:26 +0000
X-MC-Unique: ghjegNwbOeSBgZdB9OmBUQ-1
X-Mimecast-MFC-AGG-ID: ghjegNwbOeSBgZdB9OmBUQ_1796290405
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 174E61955D4F;
	Thu,  3 Dec 2026 09:33:25 +0000 (UTC)
Received: from thuth-p1g4.redhat.corp (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id DB041B89;
	Thu,  3 Dec 2026 09:33:22 +0000 (UTC)
From: Thomas Huth <thuth@redhat.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	linux-crypto@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Biggers <ebiggers@kernel.org>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 2/4] crypto: fips - Add back the lost key length check to the hmac(sha1) algorithm
Date: Thu,  3 Dec 2026 10:33:14 +0100
Message-ID: <20261203093316.97847-3-thuth@redhat.com>
In-Reply-To: <20261203093316.97847-1-thuth@redhat.com>
References: <20261203093316.97847-1-thuth@redhat.com>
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
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

The generic code in hmac_setkey() in crypto/hmac.c rejects keys with
less than 112 bits in FIPS-compliance mode. However, this check got
lost when the hmac(sha1) algorithm was implemented via the crypto
library. Let's restore the same behavior from kernel v6.16 and earlier
by adding the key length check to the crypto/sha1.c file, too.

Cc: stable@vger.kernel.org # 6.19+, see https://lore.kernel.org/all/20261201202148.GA501764@google.com/
Fixes: 8bc79ab67d78e ("crypto: sha1 - Wrap library and add HMAC support")
Signed-off-by: Thomas Huth <thuth@redhat.com>
---
 Note: Please don't backport this patch to any kernel before 6.19, see:
 https://lore.kernel.org/linux-crypto/20261201202148.GA501764@google.com/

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

