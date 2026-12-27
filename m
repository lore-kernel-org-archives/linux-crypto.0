Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798412059;
	b=OPit01GGwGKvPjinQZ0V/fWAHGXZ2pV3sSW9vmXtZb9Sk/e8bKqfSHoWg+WWE+ia5NZd
	 8F3l0A540kQdP9ziPwfY+c3z+dlN1ko97qppIREgZ5n34Gd6EQTpM3nZ4OdmMPLo5UeFr
	 5S6Gh56vETXTn9JPuvkX+1UqXat2VFo4yn6kkhepM/L6yHFydTwrGF/eZV2Z01phFnZSA
	 DpGM/3ul/n3Yy1+3JBw/+PSRRsCIp4AtAQ03S4oGvLEH0LXshud81u/ELKuBgR9JD8B0V
	 czvDiSavSlaeAcUp1YcDDF/uD1aHG2Zbrvcs8pkmA9P4+6Fx6Ee3ctNMwOVygtHwThw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798412059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pFNzdchRUgimiVVqGidWXq2On8S4VhBcJIADgpS0JwI=;
	b=AqpyTFBYDFkE36IhEHe5QBdA7EJAONKSRtTuOW4em+nn+1zrIvs4U8yV1kr6mobUYlGp
	 EDVYua0b99nRPR8I6OrynOFeIihlT9LxzgWIKj302IMlesrRmatL1ImgSMZzczK7Bx+nk
	 RcmmWaSNuO1FxllTgGm6N19KE5aQbn2oPVQJl2r5iIvlYzOCuWNHZv4lmbi+u5keU5UdB
	 8Jem3HeLN88o36XoJHQunzBY6EDdCs6APlOQuwtwYLkCUP16ixf69XT6PrwaOxAstVEht
	 PgW1WLOqjduiCVJ53aIS8ywMLD6RsxKRevVSZEwwK6Jll6p3QpVsvC7aB9cNTDyoQgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZNWEXHoO;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61713606A32A
	for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 22:54:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61713606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZNWEXHoO
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-15ea896ddc8so5680054c88.0
        for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 14:54:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798412058; x=1799016858; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pFNzdchRUgimiVVqGidWXq2On8S4VhBcJIADgpS0JwI=;
        b=ZNWEXHoOE3H/TwaWq9pJU1qLf+1h+j5T+Wl9QaIVVmcidPMd0x2nUaF5lizJPcpEvl
         rXWxB+n1gNq/tVd3F/w+DtgditLuPiCHgDhFKOK2GR95S3zdhlTylTW0XwyuWQtDR86T
         gMquWHkM6+XSJKZZYRLi/RXk6udOJig9h4kExlXhmqSevOV9rY6KBgFIMXUeJRvi1ckf
         eHpboxjhNQEv7X21FuHRSidkuXtmkBH6Ok2qljSFCW6i9xuLX11A+m87QFdkOlWGegHg
         5sbQZMygbSblUhWgTGBTL/DCo4H0ID3kg27QwqUBGmhQZV8bhBvLXPPw7IW+1OQyw7aB
         SJ8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798412058; x=1799016858;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pFNzdchRUgimiVVqGidWXq2On8S4VhBcJIADgpS0JwI=;
        b=cV5ACw6j3CeraV2OtBOXY2HgJfMSZC2HHbtsQWS0GLjWYj7Hvh1P9RgFkOXSIOBP8Z
         EWqrm7ao1C9roRrLHDuLvzCYXpTzNB9VrlItifwtK7msgwbZnthMxoNc6wVSL+dqAV1B
         5YEeTgK6AyNoE0X6prd4tfdVJfSGe5f/6/3S9Y08P4Xy9cUa6XM7ZCYFV9XIJoTjBF7r
         oOclj95Evh2zBXxkqW1BfE0KB823dotd1lveY6VLA7BkPBWbmjjdZLs3t5DnkKRdjtza
         9k5qD3tZpfAtWshRLRJGWgPNlrmZKDVSiTELfjGu2QZtGHtRkBokGYXhvLXmUy6eAtCN
         cTyQ==
X-Gm-Message-State: AB4q+uGvIjN+OCPLP7360fn6X2EE90UMnW0Y9l8PS/4VWt/DdEFljH8Q
	ru7KjLO7QE3SoirwcYhQnIDxFC9+Uca2QbSZWHeSJ+3tAp43pc9hBG2t
X-Gm-Gg: AZFdTZf2RSs9GP/guqbUP7sd0NI023cMpir6SOLo0wyPnbl+6JgDDxL5UL8hALLgHs2
	3ydZhJhcPivu8SB5bbTLFoLqtbELStI9clm6coc877LqpBkW2Y5acFA5cO5OaPXMrw2vc9mM7I8
	W32eEvSXNCYXhTj3ofnclk14/NNsOhudx4IeVxIBUYbmlzBEL6unbYQf0qEIN6SNpJOexsUWCGm
	AuThYB/0B4xCbo74HDqzP3U5fGr2mEVqilEtXl9GoY4q9qxpO0wT9fHOrYoki5XOW3zFaz7xgjF
	duxZdyxc9RiL1sF6FL0FKSrd5kbN66IDJA0L1EaukBlyIt6S+I4N27eLY0GtgaI4ikUoGYnRRu9
	Q1hE6cno9Wf3w/+6zTOloLjN46wHnLd4gcmK8hH1/iVqsrWVny+ICvgBtgPAzHtDl6TufNJpNcu
	nS3Le7zLePQHmBRmOq+fKnnFW6pKVMeX2S5PalFQp9B0ACqu4DDgAqKkYL2oNbW4YNYV6IyN+d9
	lNFsu9x1xRfrYm6DFSyQY0ShN8XbUrj4Bx7j+LVdibm87lt9q9EYgAHEsxIVclPWTYpcgvbBadI
	oQvOc0QWug6ZWnmE7iSFTEpq0Jt3sHRbW+RWYO/tNPQWOD62sGMwS3ZHVUUVfmp8lisp7BpV4Mk
	F/yJjXxqu/menTjNp3hUytfHE+bIqGtcjUCrBSXdpD2mDR7s2u3mogWxJ6MPYZcRgylRd4Rx+DJ
	PfcqyQEO17FzV8zEgizmRqkq0kx2IAqaYxNR4JG1QCMwA2W/NIPOYtuceuEkMMLiKqUcWEqEAuz
	N8aNq7L
X-Received: by 2002:a05:7300:578b:b0:38a:8823:f54b with SMTP id 5a478bee46e88-38b277d112fmr26767338eec.30.1798412058449;
        Sun, 27 Dec 2026 14:54:18 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24cecsm21165178eec.10.2026.12.27.14.54.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:54:17 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	James Hsiao <jhsiao@amcc.com>,
	Rosen Penev <rosenp@gmail.com>,
	Christian Lamparter <chunkeey@gmail.com>
Cc: linux-crypto@vger.kernel.org
Subject: [PATCH v5 2/7] crypto: amcc - allocate all algorithm wrappers before registering
Date: Sun, 27 Dec 2026 14:54:07 -0800
Message-ID: <20261227225412.63191-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261227225412.63191-1-rosenp@gmail.com>
References: <20261227225412.63191-1-rosenp@gmail.com>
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
2.98.0

