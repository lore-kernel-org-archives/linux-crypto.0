Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797029358;
	b=DBSNfiShVmiksNSrtyGMrEuJkXGUl609PKV8PcUF2mxMqexbW9k1JpBzaeWGBy8G4N5T
	 6fJXZPJyrPa5naARhTzR/DbnSr+xLjFAdDHuutBD7d4Xz2AtZUKjCOyX9rW+O7xTl+jEo
	 7hjyiIEkHQr4SeCnzwtoRnr/d4Gf7bT7wuN/i6qt0mMZXiQra8LfZVCleX/8qOD+bk2tQ
	 odZvZ5lrCLSwrlZB0rbT98cKGLBVkiZ5PWTxAtq0CxZdr7StyHZB12NcluJIUWSTu4CdY
	 eZ1T+gND7mNpFrlPmhNAWQTHI6UvfLOq+hj9O3rCy2/5CnaiM1xgxP2px4EPGgAA2rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029358;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PEN8mGgobaW117Re0mSMVIj6/Bcgnd5Z0WG+8O89SIM=;
	b=ZGWKjQNO8vCUrlUcF+Fr/+JVwsy4O/O42uvXqX6qAxpDUPJHqbHtnEYrV67E+FrY62TZ
	 HrZakTorYup0015zWqWNmE/WA7QEX4pX7jHHXmkmLVQeGTTvDkWDs46QjMwUAurJhVlzG
	 rC1mKEw2J29rY6enYN3vIB5WohcddIQcpznYZOC1+AgRi837qXbLMw443HOPrB3LRk/6C
	 MoC2hO/iFzaDl7TPD/JexeiSdzQXbCUpv8IXdcTILAV3CnEWvHGBnYef/sgKbMao8zdts
	 87FCZ+P+nSHOmTKn9/PR0Z0iq1McRyOGeySE0/sMaPZ8ptlRObggaLKspRQMRimzJVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J54dGoIb;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CBD160A5BE5
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 22:49:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CBD160A5BE5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J54dGoIb
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b413997581so790307a91.2
        for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 14:49:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797029357; x=1797634157; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PEN8mGgobaW117Re0mSMVIj6/Bcgnd5Z0WG+8O89SIM=;
        b=J54dGoIbKcqRHwQ/DORwPNXz5NNu/SwDhnPm3rIYbmanGKesg8QWqzDAq8vpURhDot
         3DZFhzlEjDedtWhYa/oS31LXxjosHxoQnTteLVDpE9R2RnOeDAqViRS2b2l/fwtEjKRL
         ExXann+Sf3Zl+ZovjtQuf0C1kgE/3qAaLqGXMG/Yv7LNNRBV6yuTuzgnF3bnAHe9LJX6
         plGV8oSCAt+kGdHhIfkpfBF3EajNGxjmdXMhVSYRG0LYnuy+rsYr17FUtwP/Gj7pyV5a
         WpAwWl/xwKLurBUbT9RvccaCkm59he/Nhz+mB/D6kP2QtSkiEYlyxu31mKoFvgb2cifL
         bvgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797029357; x=1797634157;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PEN8mGgobaW117Re0mSMVIj6/Bcgnd5Z0WG+8O89SIM=;
        b=qY0TIs6RzFn8P5qN/qmric7S8yO1BHy7Q/0zlMzehuVVF804jABjBl5507PTurM6li
         Vv1MDy6ftSYf3LW2AdnpexNjlEjw33FkzGxeKbtUGvdVAIcUBqtbmJW/dhlnMlnpprvr
         UtevWwmewCm+k1eu1DQ8O8k0mWPXIsxd+LQ7OJlYDfZtIBj3Y18jLTuZ4pX9lARMH/tG
         JG2hFs90SKUh9y07pWBNX/i8wL2uFxoDbH0AQUdYGS+1biYTd7MPlht2FIuN55AraTgS
         D7itjqzCtKIOH4kb4NZJGFqy/IyJreUmKvTbAmmz/A27wDxo4ljBzabNlEqPuQ9D7bjS
         aJAg==
X-Gm-Message-State: AB4q+uFaHTP4rKTRTIsz7F6Qf9ROaXD42eRhjcoRq9BZLX9DQgVQxBgM
	2e9BpgjwK/iGi6mWjfOwSuwb9gGQ5Y+8GJ4nJ3rN3J4/yD7kiAxK/nT2
X-Gm-Gg: AZFdTZfbpxH00sNa969OWUOv62nE3Xmnh72PUEIfQl01zy7BWxnJrL+QeTy9+jwso5h
	GJb8QW+I2AKMEIE3EGoFZ+FiYom2heCWbkflohHwISDi85SKmwqiVZNS6vNP1eO4eylKdONVsfB
	YMnjSolvRi85Ew4SI4GhH4irpW+4L6j/U3+w8kgOZJ49f5LZWJT0OSASDT5sklsETTZDnkdsvgM
	dKfV0BuMWdlUKA4IyNt+9T1fbi0UNzOMFFBRzrwPfEr6P9J8NfAH8CVs6KsabpegSYvG1dkGO9H
	n2rdnK1qNw8m4fuLuaELg5IiGnbyQjgKf/ap8qbPNC0IKW+mySxGt3sWVj6Drd27Jdhfkh2HNXO
	zD334htwv1r2pSJiZR1lTjTfEt7M4wbdlwXOPrp5HiKB9vt3FuWSW4O/WxV5KK3Dx6R4ZiSDhHy
	j4aJhtrFcv+SxsOd7ptn7onBaNJ0RKckdN79siHnO8Ai7yzL7ioMvWGNxZAcEJa6WEmtWIenlcT
	yKwECC2/CDCR4HVkOKLuOqdrC2ezQo2tY0zcbiiJfongZpQ1E/PCaiQzswQFMuZYWCB7lpF50KK
	Gsvs3XhnTsSUmBYhZFv4RbV5Dqvx1mJluO6RRT1/LwQ3g0LNIyhl5xj0BiEsDR/6ylg2YgFIJFh
	cSW54h7Gc63B7jm6GMowtcWEmgKAiqiXf2MeQKuTivq3bTqNd1lkI+Sebe4rimrAJybySTYTcYw
	eivfPk0Ry4phXAlPJX3T3Yl3OM+JlPrjgsBE+27tBxeEdcfDOpTZ0/p7nV0Tw=
X-Received: by 2002:a17:90b:3911:b0:3b1:b66a:c05 with SMTP id 98e67ed59e1d1-3b8e05e0b68mr46024a91.14.1797029356786;
        Fri, 11 Dec 2026 14:49:16 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f28459efsm2613109b3a.52.2026.12.11.14.49.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:49:16 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	James Hsiao <jhsiao@amcc.com>,
	Rosen Penev <rosenp@gmail.com>,
	Christian Lamparter <chunkeey@gmail.com>
Cc: linux-crypto@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 1/7] crypto: amcc - fix missing DMA memory barriers in descriptor handling
Date: Fri, 11 Dec 2026 14:48:53 -0800
Message-ID: <20261211224859.570943-2-rosenp@gmail.com>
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

The descriptor ring lives in coherent memory that the engine scans on
its own, and PD_CTL_HOST_READY in pd_ctl is the ownership handover; the
INT_DESCR_RD writes are only a doorbell. crypto4xx_build_pd() sets
HOST_READY before writing pd_ctl_len, and nothing orders the descriptor
and SA writes before it, so the engine can fetch a descriptor with a
stale length. The wmb() before the doorbell does not help, since
HOST_READY is already visible by then.

Write pd_ctl_len first, then dma_wmb(), then HOST_READY.

The completion handler takes an entry as finished when it is marked
PD_ENTRY_INUSE and pd_ctl has PE_DONE set and HOST_READY clear. Because
the entry state is written after HOST_READY, an engine that finishes
quickly can complete a request whose entry the handler then skips as
not in use, and nothing completes it until the next interrupt. Marking
the entry in use earlier is not enough on its own: pd_ctl is never
cleared when an entry is recycled, so it still holds PE_DONE from its
previous use, and the handler would complete the half-built request.
Clear pd_ctl when the entry is taken, mark it in use before HOST_READY,
and publish the state with smp_store_release(), read with
smp_load_acquire() in the handler.

On the completion side, crypto4xx_pd_done() reads the descriptor and
result data right after the PE_DONE check with no barrier in between.
Add a dma_rmb() after the check.

Fixes: 049359d65527 ("crypto: amcc - Add crypt4xx driver")
Cc: stable@vger.kernel.org
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/crypto/amcc/crypto4xx_core.c | 40 ++++++++++++++++++++--------
 1 file changed, 29 insertions(+), 11 deletions(-)

diff --git a/drivers/crypto/amcc/crypto4xx_core.c b/drivers/crypto/amcc/crypto4xx_core.c
index a2ad8cf1d2d5..dd3d946c64c6 100644
--- a/drivers/crypto/amcc/crypto4xx_core.c
+++ b/drivers/crypto/amcc/crypto4xx_core.c
@@ -762,6 +762,12 @@ int crypto4xx_build_pd(struct crypto_async_request *req,
 	spin_unlock_irqrestore(&dev->core_dev->lock, flags);
 
 	pd = &dev->pdr[pd_entry];
+	/*
+	 * pd_ctl still holds PE_DONE from this entry's previous use. Clear
+	 * it before the entry is marked in use below, or the completion
+	 * handler would take the half-built descriptor as finished.
+	 */
+	WRITE_ONCE(pd->pd_ctl.w, 0);
 	pd->sa_len = sa_len;
 
 	pd_uinfo = &dev->pdr_uinfo[pd_entry];
@@ -871,11 +877,20 @@ int crypto4xx_build_pd(struct crypto_async_request *req,
 		}
 	}
 
+	pd->pd_ctl_len.w = 0x00400000 | (assoclen + datalen);
+	/* Pairs with smp_load_acquire() in crypto4xx_bh_tasklet_cb(). */
+	smp_store_release(&pd_uinfo->state,
+			  PD_ENTRY_INUSE | (is_busy ? PD_ENTRY_BUSY : 0));
+
+	/*
+	 * The engine may fetch the descriptor as soon as it sees
+	 * PD_CTL_HOST_READY, without waiting for the doorbell below, so
+	 * the descriptor and SA must be visible to it first.
+	 */
+	dma_wmb();
 	pd->pd_ctl.w = PD_CTL_HOST_READY |
 		((crypto_tfm_alg_type(req->tfm) == CRYPTO_ALG_TYPE_AEAD) ?
 			PD_CTL_HASH_FINAL : 0);
-	pd->pd_ctl_len.w = 0x00400000 | (assoclen + datalen);
-	pd_uinfo->state = PD_ENTRY_INUSE | (is_busy ? PD_ENTRY_BUSY : 0);
 
 	wmb();
 	/* write any value to push engine to read a pd */
@@ -1022,16 +1037,19 @@ static void crypto4xx_bh_tasklet_cb(unsigned long data)
 	do {
 		pd_uinfo = &core_dev->dev->pdr_uinfo[tail];
 		pd = &core_dev->dev->pdr[tail];
-		if ((pd_uinfo->state & PD_ENTRY_INUSE) &&
-		     ((READ_ONCE(pd->pd_ctl.w) &
-		       (PD_CTL_PE_DONE | PD_CTL_HOST_READY)) ==
-		       PD_CTL_PE_DONE)) {
-			crypto4xx_pd_done(core_dev->dev, tail);
-			tail = crypto4xx_put_pd_to_pdr(core_dev->dev, tail);
-		} else {
-			/* if tail not done, break */
+		/*
+		 * Pairs with smp_store_release() in crypto4xx_build_pd(): an
+		 * in-use entry has its stale PE_DONE cleared.
+		 */
+		if (!(smp_load_acquire(&pd_uinfo->state) & PD_ENTRY_INUSE))
 			break;
-		}
+		if ((READ_ONCE(pd->pd_ctl.w) &
+		     (PD_CTL_PE_DONE | PD_CTL_HOST_READY)) != PD_CTL_PE_DONE)
+			break;
+		/* Read the results only after seeing PE_DONE. */
+		dma_rmb();
+		crypto4xx_pd_done(core_dev->dev, tail);
+		tail = crypto4xx_put_pd_to_pdr(core_dev->dev, tail);
 	} while (head != tail);
 }
 
-- 
2.56.1

