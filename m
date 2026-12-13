Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797154462;
	b=ITsdcBKDD93PL5XIDfvS4H38xGGZEN1QZt3xUNPlq8BJalOZZJTATsaM5uTjisomwFlu
	 YepWa+TKHw/Tj0sAwmHbI4+5pXXyJ0POBhCnYZvpclc9rfbCnUgjV1MrNQ9u8Qj7BwY4l
	 o8EkoijmVJTf/pHrEXnrtbYyJS6Txs5IXfxjde4bEKKayqcKGSpQ2T1fli786I2Yha5Xa
	 bg1wHpF34v9boPLtqea8Y02IIeRtGzMHMi14OhQDn1AV3h5gyHPcv4Sed4m2O/BCK6JuA
	 okaITX+SldmR9L42T6MOMNJyTC3MDxyao62c3TtevsP+MDjwb8gdqaCKntGVK7RQTTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797154462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OuhzYYtk/bIkJaRt7+DA+E3tdXAmGyjhIOiIaGQbzjA=;
	b=IyhEboLssziLwv3/utFE/iG3xtTMxRCifmoeop+eyBUIrl+Rgw5IfjbkC6k8T9ecAdIF
	 Iiy1idRuv2W1u6ne4tXRXAgWSfb7oubW9uUg6inb39hm45u9Fi7pfSAgX96iJkVtPFtFX
	 BAbHe1UJsZXMQKrm3PhSyeocZjLuJZuRFh61AOa2yDJqMyYJSHmk0rfQzlX0f8zw2EUk4
	 9n18DDqURGFpVcy5irCicXVC1jvrFPsQuSl5kbK//YqXQdviaanoYz+KkBWUdMGpUSyWz
	 ZMcd03qFq3Xewfs0JMXTkC3Rswy+HFSRqHJbcfCf8U2ix/+Oudn8ycxM8tvlI4npscQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qpB0zNkF;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12F85606A330
	for <linux-crypto@vger.kernel.org>; Sun, 13 Dec 2026 09:34:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12F85606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qpB0zNkF
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f1a4443407so10169875ad.3
        for <linux-crypto@vger.kernel.org>; Sun, 13 Dec 2026 01:34:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797154461; x=1797759261; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OuhzYYtk/bIkJaRt7+DA+E3tdXAmGyjhIOiIaGQbzjA=;
        b=qpB0zNkFlGs+Wmh+lGR73UaD9PzGJbHS3QEPzh3Pg4XkbBdyK3KPDJfAaBv5kymugs
         Kho7v9jx479h+fUSE7Ex2nWCT2B1Fw3M5sVOQzc51ZSclT6C3Hau3KTiatu9nLYQpEYT
         qd8A1RbBKkKN/S4kv0eudUBSCaWNRBxI67XE0Jzvtgec8AiFtXr75utiRve0kA0VCCUI
         +2MCBnIQNjvGWDzOz3FbDQM+v4gwCXK7wRF9EeoYkUIdZ9KaDCjmgEuiFjq85lTuOP9N
         IjPRK3dcKLzrhRCMLywqOcL611vyyUGv3GjcpP73Lu8nB2ummKlMczjRVLy7YI+Nupt3
         GMHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797154461; x=1797759261;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OuhzYYtk/bIkJaRt7+DA+E3tdXAmGyjhIOiIaGQbzjA=;
        b=V2Gewf1ygkvUb+gXnSGKsbvgrORw2Qv0ESIUc3M1+xSmH9dAHsWEm9opHcjiTFjbsg
         HC3rCcqYZ4tLr+5GVq6v3+MKnWbpzxTla2dChe0K7z8NJ1Rs9PzpZm1dxPZ1tI9llYI/
         qyDlxQkyQSdmMPLLJtHmc0AruGn+YxGv8WejIt6UO+EEj/O+WXPRHsEzcaQW7HNIVkHf
         iG+VguptN0cH63Oyn3N7Wdby2i+cY+VWd+YN0WdHd5y+jCSKYAv3R0J5OjX298oXIPPP
         yLPttR66BDf84DRRAmNpx0AobDUC43rHDNP9PE3kjGPOQmjRhuTqu7Z+B9uAC2w9Oi0Q
         ezSA==
X-Gm-Message-State: AB4q+uGnpMVagszxfyR3doUvyXj5lfHQU5Y8CRBE9LzSBlGcK053HvVd
	MDXcVX1su72Y+rYEDUKwZfv1J0biolt3qw8YKgg9SZsed5lBwxjv0C3N
X-Gm-Gg: AZFdTZdyeRHT0JkN6Fj8n6QYrdVoKuC9ozhwWjfh2+ivboBplDY+3tBF6pAfzZpgQP4
	KzCganC6TwL4EA0d//SnxL7ytwzIsLh6Zq3GCIcS3451oxUYGwciTWHEE+HBCSC1SQgMbpHHQFi
	VMspcvYU9ADhzdbTtHiJ1pIh1dU7JLIvXYf1lyHTnjF9DRfLeieUV0RNAcCaJdlGGtstpAK4ZbZ
	LUnj1EgfVd1TthAagJIAN+7VarU5NYrZ51xnmyEMkrVHdyv8xXsAx+bPhgZkcwV1rSxHpV5qVm1
	0sYeharBjezge1qvvM5UMlSPOZ4smZ70QMoxSIxT9LGc4emU33Pm7xXKlBmj8EvvPHP4Dunr47v
	eX3ATd5yYAp7YrKWLZ42P/Dfmi+/sh5WlSsf3+iWGjIDu31ALwK2yFb/V3zzEeuEoTq8RjKQSOD
	xcEPPpRziApvTLAID7LQ8wnrBqljz0TRzKZZATrSNQuphqi+6gqJWwfiVfTD0Qit3mjZ5AoJbNt
	d0QZT6KTHvME1ZbC7J3xGhI3Uu9KVbkXsIvbXhX+AgurQstR2/WfKLuc5y8Qr35sGyK+SxLRTb5
	gWdPuJdNB9uBOkNV5OSL4nHl4tUFMSce+gHgYQz7pAWAeQEq1v958NdUTvA6mNz+ROF0fnO7Od1
	VaDT1EB34KRwIzjbJUkuPe1Vpbko83fVVx2Af4OAx5ZDJE27BibXKoGH7o2eLvNUcEwn6UWgT+B
	UH08TnpAF8LAAqds7nAMCRhiidfu2ODw2BHp04GgYgwi12rsexoETL4O/s1Kk=
X-Received: by 2002:a17:90b:3f43:b0:3b5:a3:4423 with SMTP id 98e67ed59e1d1-3b8ea024384mr2149550a91.28.1797154461475;
        Sun, 13 Dec 2026 01:34:21 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc42d334sm5782898a91.3.2026.12.13.01.34.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 01:34:21 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	James Hsiao <jhsiao@amcc.com>,
	Rosen Penev <rosenp@gmail.com>,
	Christian Lamparter <chunkeey@gmail.com>
Cc: linux-crypto@vger.kernel.org
Subject: [PATCH v3 7/7] crypto: amcc - wipe the SA key material when freeing it
Date: Sun, 13 Dec 2026 01:34:00 -0800
Message-ID: <20261213093400.3369899-8-rosenp@gmail.com>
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
index c5bc32e841fe..2175fd3ef34e 100644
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

