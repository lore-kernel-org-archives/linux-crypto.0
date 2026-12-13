Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797154452;
	b=yV/X6TahiGLlLAGpJLS25sM5iyW/OFeIc0bVhcdJ9OUMhg43aKZynHnyFX+UbLieWocn
	 nJKBGbEa0o3SmhF+D42BtzeBFii6ecVsMNWrpsGp6pt20HCdTjiQfJJkOsqifTcLivhs1
	 uARWEG1+Nxvk44wSIw5ffrxzszVg5ENXkc5SHSKp3QdNoIC5MvWLq91WDHwbqX0VLDaHM
	 FxH8wJoeLoZGFlcTPRD6dNx5J3+6v+i5EUOMhJ8KFQc4rXlTFF7uGOZ0WyDpGMsLdlcfb
	 R9s9M597h+vUXmfv7m5qhgPzbRTh+Cn4lch4ahjEPjahqEsuIT+004SHVuIq3xpARFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797154452;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MDR4BS73Ywf4kfEzX5OtNP5oXk7D1PzZujJavTUfPwM=;
	b=KUhfyVTsJPJGWstTg4O0kjtYp95HkzTx6/aE01fjG0oMJxKTIEsO/0OtBkfE/MH0kJxU
	 lq4kJjhElA35wnq/Z61BDv5Lvunn9BLD1NVid8IVPlkkOD77ImGRjYaU7fsGbG5khZa47
	 xRKQwlkUAEGA8KDg3hLl6VU3MrcIf6QmxO3eRUf4xkk9iCLFicta6SQ4QC5vjX2AuTvd/
	 3xtYEzmzBvvIejpC2uGYpAE4ZvWfRGJN+f/CiaTaeYuTuUf9FDc6p591tijzMdwb1yQim
	 F79h/YAxj7P+Cxdtx8gPCCTOcQf0xa8jzrbaIUALv8H9gw/ICODOI8m0zRra+MloMNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WLHPKRAK;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69C12606A327
	for <linux-crypto@vger.kernel.org>; Sun, 13 Dec 2026 09:34:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69C12606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WLHPKRAK
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so1590014a91.1
        for <linux-crypto@vger.kernel.org>; Sun, 13 Dec 2026 01:34:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797154452; x=1797759252; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MDR4BS73Ywf4kfEzX5OtNP5oXk7D1PzZujJavTUfPwM=;
        b=WLHPKRAKoJXL/Hk0ITZEyxoemFs+H/Torx9qetlFB7zW3gPCwwC4MCw15430DwyOi4
         kqlncvnxZ/YFrznp/9ldznQz/Wqo3Jw+CRVhWpn48FdVqYfILl/CowngYQdT04tqHGcl
         k/s71TpPmZK95me1LEOo0bMMfpX735b2jUWYwp5JLsGAb8KpJji2eDLNqU8QjR+w+bHq
         qVbyimIw6TTj6OTvJzsVmRcI7ZRAT76E6C1h6ztIhYWpoB7lbATzwLx/DDLaHE9/2qeK
         mEMRu11rvzvyhz2pUD66SP0mVSaExWee0swHJrJ+0uioubEDQBVazvQp9cFNkMtgL6FU
         dwjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797154452; x=1797759252;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MDR4BS73Ywf4kfEzX5OtNP5oXk7D1PzZujJavTUfPwM=;
        b=MYJmqUW+su2L/SmtYE9eMuLZpwkCEzGY6X9+9NB/y3m+5KOguN587otvOdxnBBvys9
         Rn23xc20ckksb2TC8b5YdvO3ZPwsCfSWUKIv0cqgDXxefcHqSf9qK6TmuptA+7IKzsl2
         YV91iP5PYTcn9nHoNCGOOgy9i/wAyf0CeQrXqmjOAukj61lAKRRv6YC62+76TWlSTUTO
         tRCxe6xyWVwwOWiAIeV2Yoo9xEgr7ie2LRSlWCBzuuE3XMlSMamR4ePjtN2tOXKVhoPD
         WyTpPs5VqbZ08RHhjLD78rdI6VyoOCKSl6sz5IyyBUduMToDog4vFuS9QomGrGf/T+++
         fHeA==
X-Gm-Message-State: AB4q+uGqYB/e/acXUjWeHnv2VKqYUGlw6EwATdh4g3iTaft8Zfaso2BI
	XrFU9LnNmhQ/TKL/Et7XVaJl8XwlUz2aWWsWVyG4/0nhle4+kBaExbFh
X-Gm-Gg: AZFdTZf7UntyYZyfFpGp3HDaK1T/lqhtVQHSQ3E71UJq+spLVB6U3t3oxQs+r84de9L
	FgjvHxUZBlwav2k2rD+62NeCxYubhGhDj6KG9tPPbrf73lFcHG8JLmdNwslSDHQn5LDIAprOpER
	R2tFCF8xRY5dalHiGg04WL9QQuP/hyup91MHJ+wlCTJhvvKOUQFFn42kvDb0yQwuHE6lNQBlfhH
	cj4PHByDU2+/Zg1seGQrqG/jMZNoAPFXMXRKj2ridvl+uYujLuWic9m6pI7OF8PWt0alGMjytjf
	L1jrDxoSefi2GjgVuedGxGqH8/tjbckT+cwjzWRkAiqXmmtykuuDLdKQyTvyU9SpI3xV6zRtRNo
	HO5hTxStHXGTDYkg72FcfrOYut+5oOunYHbjI3P8uiqkjIamsFn87PNsAgZ6T3UFn6GUyXfYkoD
	fRarBWq0LQJm5oQC2LM3+1VN6ipH7yieqpEYvd0SQWT3DYvbxGD/bgBDbHhJ9N4EXaNPrR5PnCE
	z39lDsKfw1vydGTPU2DZJcQYX8mfaFgAQAH4bDnUUiUub2lh7NLYOnr0BYtJK1FWT/MtuXXAnQw
	sLyJ0jv8Kwb/ojSRWsQvQ/EoXQ6wkLNHaGEjbWFqf57WntuwozZuBhBsQaYJnlsVEfzXZt2FUuK
	yoBwiWNLF5XEtp9oGcQ0lpeoiwdOYyiPC6/VtxBhmXW8cFn+tg1tGN/iDY7F0P27Yr4T76c8t49
	9bppcDMFuJC/QBQa/uK6zMLzlaXfFlMqleYJLLLUVYzAGrMW2GxJYNhxS24Bw=
X-Received: by 2002:a17:90b:17c6:b0:3ac:450b:164c with SMTP id 98e67ed59e1d1-3b8ea01c8ccmr1934870a91.47.1797154451730;
        Sun, 13 Dec 2026 01:34:11 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc42d334sm5782898a91.3.2026.12.13.01.34.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 01:34:11 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	James Hsiao <jhsiao@amcc.com>,
	Rosen Penev <rosenp@gmail.com>,
	Christian Lamparter <chunkeey@gmail.com>
Cc: linux-crypto@vger.kernel.org
Subject: [PATCH v3 2/7] crypto: amcc - allocate all algorithm wrappers before registering
Date: Sun, 13 Dec 2026 01:33:55 -0800
Message-ID: <20261213093400.3369899-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213093400.3369899-1-rosenp@gmail.com>
References: <20261213093400.3369899-1-rosenp@gmail.com>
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

crypto4xx_register_alg() allocates a wrapper and registers it, one
algorithm at a time. If an allocation fails partway, it returns
-ENOMEM with the earlier algorithms still registered. The probe error
path does not unregister them, but devres frees the device context and
descriptor rings they point to. The next request on one of them,
typically its own self-test, is a use-after-free. With an allocation
failure injected at the third algorithm on an APM82181:

  crypto4xx 400180000.crypto: probe with driver crypto4xx failed with error -12
  BUG: Unable to handle kernel data access on write at 0xe4fbd028
  NIP [e4f9bb4c] crypto4xx_build_pd+0x174/0x83c [crypto4xx]
  [c188b7b0] [e4f9c888] crypto4xx_ctr_crypt+0xc8/0x188 [crypto4xx]
  [c188b9e0] [c035f098] test_skcipher_vec_cfg+0x3bc/0x890

Unregistering the algorithms on that path is not safe either: with
self-tests enabled, a test that started on registration may still hold
the algorithm and have requests on the engine.

Allocate every wrapper first and only then register, so an allocation
failure leaves nothing registered.

Fixes: 049359d65527 ("crypto: amcc - Add crypt4xx driver")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/crypto/amcc/crypto4xx_core.c | 24 +++++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/drivers/crypto/amcc/crypto4xx_core.c b/drivers/crypto/amcc/crypto4xx_core.c
index 3fc30a9e69e3..66831e33a3c1 100644
--- a/drivers/crypto/amcc/crypto4xx_core.c
+++ b/drivers/crypto/amcc/crypto4xx_core.c
@@ -976,15 +976,32 @@ static int crypto4xx_register_alg(struct crypto4xx_device *sec_dev,
 				  struct crypto4xx_alg_common *crypto_alg,
 				  int array_size)
 {
-	struct crypto4xx_alg *alg;
+	struct crypto4xx_alg **algs, *alg;
 	int i;
 	int rc = 0;
 
+	/*
+	 * Allocate every wrapper before registering anything: a registered
+	 * algorithm may already have its self-test running on the engine,
+	 * so it cannot simply be unregistered again if a later allocation
+	 * fails.
+	 */
+	algs = kzalloc_objs(*algs, array_size);
+	if (!algs)
+		return -ENOMEM;
+
 	for (i = 0; i < array_size; i++) {
-		alg = kzalloc_obj(struct crypto4xx_alg);
-		if (!alg)
+		algs[i] = kzalloc_obj(*algs[i]);
+		if (!algs[i]) {
+			while (i--)
+				kfree(algs[i]);
+			kfree(algs);
 			return -ENOMEM;
+		}
+	}
 
+	for (i = 0; i < array_size; i++) {
+		alg = algs[i];
 		alg->alg = crypto_alg[i];
 		alg->dev = sec_dev;
 
@@ -1004,6 +1021,7 @@ static int crypto4xx_register_alg(struct crypto4xx_device *sec_dev,
 			list_add_tail(&alg->entry, &sec_dev->alg_list);
 	}
 
+	kfree(algs);
 	return 0;
 }
 
-- 
2.56.1

