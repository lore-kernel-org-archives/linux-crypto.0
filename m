Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797029364;
	b=Mab9uoE7DYYRMC21kqhAD1YcXvh237CSod15DNj78JMYoKcbR2pJd+XuYxU4fB/9Na0n
	 Nqjgi2HLnwBYSdp91oDsDRf4LA7NwNk6YYuGr1ogx7/hm3htZatpdKlv4/bqfJtIV6Kxt
	 9bKG4bj1XLIB7vqcYROIwOlrBPkG+Uflob1K9u0BzY80R1+1rSep6w2KaTxyO7pg9dO6B
	 E85hANKa1lc4w8Fqy6106M+Ik0uJbpvn/f6Zl5yyU+Rde/peIYlSHt1u3cfn1lfhTdtGE
	 AB2eiNgmtfLW1VwlNycjC9ScUs5w7Wd6j2pa/8FORlTIWBzL9BAWN5gkDczfaKokZRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=l17CtDBPFbsL2pDwzeIO/upOZ/FbLoZstQRv5CrjDeg=;
	b=BbR/E5ng8iQHJtWPGI/SnA1/1LGv+/cvWkup58YtptVHbGKfmADA1rNd1mvy/DFBnrMw
	 F9plDGLiwH6Cjehgd5UT0PAaXzCKmt3p4Jhoh0DM8ug+KgqdgSoOWVpoD4yMjsqCJh5Hf
	 e5euvkVNTKBrDEf9GgZ3afWoR2RN0qK1dTmGuB8hMp6RGOBalzb8lNxD0WAB4nQGiXv6f
	 oWJMH4SrOUN1bIY2NWmNbt7urs2ia3y0yyJh3xeoCi0/o9zh43b8MaIWyCRwrdKNwe1qL
	 GJuIWk9B6xOsv/SFtMZD4Ex4qW/V0L+GJw2VsLxz1N+IjWVIYkYR+QhzuDypCyxzf9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uqd7xrCM;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBA22606A6B0
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 22:49:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBA22606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uqd7xrCM
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8b612fd74e1so535528b3a.0
        for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 14:49:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797029363; x=1797634163; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l17CtDBPFbsL2pDwzeIO/upOZ/FbLoZstQRv5CrjDeg=;
        b=Uqd7xrCMtBmv6polUqGrOVQJF8CtwJBM09OUG+1nEfjZ2BeMLkkGOhBTUkVBDAmO7P
         b3X85d7faLSgeRFWLaazCXqHzYkJ81+ZMZWk2K9r5aofK6vcfIo+DATKssc5n3ggcvSf
         2cZ1iGXtdOQBMrigh4gpmYo3ZDsHjw2d6TOqchLxUR1bEWleeE5cglm4nudyhPDFm4+N
         ZczdYPAc4DisdmW9qO5GUBINadUjniu2wYBM6I6nrm2e5NRQZrnOeveIBAV+ob3xdRhi
         i77H9z2egCJhY0DaDXAGgp10UhpB2ZboQMjC8bxr5PGtCN9vTmRM4N0mkI/CL7aTH2If
         sblA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797029363; x=1797634163;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l17CtDBPFbsL2pDwzeIO/upOZ/FbLoZstQRv5CrjDeg=;
        b=tbiPqXCTL2JrYi5ZXvbujQ+xugPdF8iTOyUgg+rXKflmn5xejY2kDGYL7uAEjMGaUu
         8SfiDI8ZyVfc7lZVdoZhoDQWAyQN4lNT+GAgj/UTzmf40+qHvUkDM9Ow+7aPbJ+GrhvZ
         MuawfQODQ0ZQ1hS+cImZqMrOPPV+/uBa6WpM8g+MpGMDWW2gwx+rRAqUl2D7ZNJnby1H
         0k/jl8oF9yfa9zuTPwaiy022clRmKN6CWkd+/kbgdzDommiAA3DooX9FYFdqDstiD3+o
         ignjtPbCKx33AApb/N1xeL+JIgMWY62Hsuf5nu0GZc6dTbwJKVRG/13pqCX99KlAVczj
         WZrQ==
X-Gm-Message-State: AB4q+uGTVi3Kt14lzL122if14JZATlnWe2CA3ETMJlJA5vG4alGmCs6a
	BbQWRkYf1DRuEbbE/y9m2CmSMGGkPb1l3n9t66vKs2lDyuqclHWNiiIFKLHNeg==
X-Gm-Gg: AZFdTZdoXaDhSXZtb84F/CeP5McrzWo8mcWTGvr5y1dbFnPqaKlQWeAyxERlck20eLO
	0+itUC062yt6Souh/alIbdgFAwkTWWDj0WJAPP+GPjHpzlq7B7ZiziQu1Fky9DhfVRZpSZuvdvy
	LYc6jfqP7dxU8ksrzyLsg/QGwIwAhpIuJSWpHPUuRmXAG2fnt6HpTHK4dn2SrGVfGLoCvZaqRAy
	kb5rbtjU/togwjKr2wqTeQZEqRgjEujgdk1xHl/t1eWmXhYPCQop7eRX4xVcblBbi0udxt703bA
	IWxN8wJUTwRpBEmrG8y3X6xCsZTV0URpEMXP1Txn43b4ckYQ4kSX8J/jCt+q9NB6qIqfdDU5uRl
	2d1HE6xi+UxLXbsx+nFAO1pFFJ1Zjs5oQHAQwqrTxyM+Y6IIoa/YvgGcao7CwWpW+WUhRA7cwoX
	qeJWp6gGirkgBN41xOE6gVG2jpE6AdsmiljBHOmd/tYg8V4uqM6HMeq0JRbS1h1LVgjBk4PjuEc
	hOUi7jW3zS5wvelvvjkAWAqxz0w6Iu04JoE8rYA9cKDqqGRMiBbwVD+7CE52xPG8vNSPRm81vJF
	P5ygdDULnjMvq107SThwkh4Dd6MwezKEXcVG0Ed/a8yjQn+zzONA9GgojV0umcFiQtoXv3l3/Ue
	LYBhrtjrGGDfOOAv4fJPBw3stIkG0uUT2mtgL+U9+fbuSm8efKznX0qa6KWyVv2w+ghW8oY+GtE
	GyuxA7Tz4L5cIHQpc0RufWZ1Y6UHT4bhHqC/tcnHo9HpBY35Gpokap/wLWoVk=
X-Received: by 2002:a05:6a00:1d0f:b0:8a0:2b8f:ba7b with SMTP id d2e1a72fcca58-8e97f0544cdmr155178b3a.0.1797029363277;
        Fri, 11 Dec 2026 14:49:23 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f28459efsm2613109b3a.52.2026.12.11.14.49.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:49:22 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	James Hsiao <jhsiao@amcc.com>,
	Rosen Penev <rosenp@gmail.com>,
	Christian Lamparter <chunkeey@gmail.com>
Cc: linux-crypto@vger.kernel.org
Subject: [PATCH v2 7/7] crypto: amcc - wipe the SA key material when freeing it
Date: Fri, 11 Dec 2026 14:48:59 -0800
Message-ID: <20261211224859.570943-8-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211224859.570943-1-rosenp@gmail.com>
References: <20261211224859.570943-1-rosenp@gmail.com>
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

The inbound and outbound SAs of a transform hold the AES key, and for
GCM the hash key derived from it, but crypto4xx_free_sa() releases
them with plain kfree(). The key stays in freed memory both on rekey
and when the transform is destroyed.

Free them with kfree_sensitive() instead.

Fixes: 049359d65527 ("crypto: amcc - Add crypt4xx driver")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/crypto/amcc/crypto4xx_core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/crypto/amcc/crypto4xx_core.c b/drivers/crypto/amcc/crypto4xx_core.c
index 240854e52a07..0c5ebe90a54d 100644
--- a/drivers/crypto/amcc/crypto4xx_core.c
+++ b/drivers/crypto/amcc/crypto4xx_core.c
@@ -150,9 +150,9 @@ int crypto4xx_alloc_sa(struct crypto4xx_ctx *ctx, u32 size)
 
 void crypto4xx_free_sa(struct crypto4xx_ctx *ctx)
 {
-	kfree(ctx->sa_in);
+	kfree_sensitive(ctx->sa_in);
 	ctx->sa_in = NULL;
-	kfree(ctx->sa_out);
+	kfree_sensitive(ctx->sa_out);
 	ctx->sa_out = NULL;
 	ctx->sa_len = 0;
 }
-- 
2.56.1

