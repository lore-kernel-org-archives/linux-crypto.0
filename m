Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798412058;
	b=f9t4THF9Xb0OSp7eWZyeTiJ3nYyvn8H9UE2UHZf5QmrmO7EEmHMPgHNIJQTSXG5yQsyA
	 L8q0I329OHUsbIGuPKtnMry9HcQcmIPGpt/1LK6m/inSkeT9Vg70ucpjP8oqb6X29Tc5X
	 PqgHXgOKJaxGRuO6bGuzv7SteL/t5cM3E0UyqtwZcZK6OvTy9S0tcdx/t2uQkpbgKZQ3H
	 0CmaS98LGoYueEiWPc8fTwAQkoXL1M1NUvy959kchSOKvHCvnmad6qEBsbP377yJXSCKD
	 h6r1VbFHHQDWSKofIDx4Vf1UrAxdrJaA40b3AhM/YnZF5/E2fH6XgR6SMe95/EMVRyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798412058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8KC0yfNlASbBpFXip89lT3mMhb7GzPR1VikoDBrO2xs=;
	b=trJGD7bZZs79LGh+a2Rbe4kECnlBx9FEgZ0PE1bl7J6hvfx5+B21lGyg2igQ2w69pNnq
	 dI9DTtVxWLJvEKQ0tOFnixgAwtaUdZ8g4g0D6f98fgDri7yQ3IIYQburI4TERE6enSkmW
	 2ouyLZzXE3Z1tuCG9yTmw0xZm8NSWOTRV7WuizaCpYILwTt+WLzYgQRt/lkP9BzotKFe8
	 KXkmZ38oQmfHl3tRJ8mpQKyY/L3tjWLZQ8qIqocT0i2/fjp5J6sYFT8eKFewdASZRg7Pr
	 Z8IDVQVX8/TpPt5vNeH/Nu7Sv+uvMtdOXq0PGVTZHF8p8My2jFYxUNVG7y/SAFlejwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dhC8KYnk;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37D82606A331
	for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 22:54:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37D82606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dhC8KYnk
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38a3a7cb097so9083286eec.0
        for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 14:54:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798412057; x=1799016857; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8KC0yfNlASbBpFXip89lT3mMhb7GzPR1VikoDBrO2xs=;
        b=dhC8KYnkBO/Lqp6AWBbgF8F7yNp8txbZcVsKF85smxZqvKn6HS7vXwGjS9kA7fA4qV
         Xz0kGF2ErX3EIgw6I7v/p2FDv1BteNKn2vSJ9mNF5VZZEUxmEJ5nZEyutQy/VdOrdrkN
         FJHVmNpcQNM3A1In5xNlJBYXOT+cjjimiLwcNuSKtgWBIFavXeS87APnUHtRK/0c3yi9
         /Zm5ZYJE1BJEf5fLdTKfPGZcZrR5535zqhvS4A8kypnqP8AO/h4e4R2r8RpBXDJEm2sh
         LvAWe8J7DrOiqwLjojCldejkIjQoJaifUmBgPmvhgXW6SkIMm2gSv2xFmzciUOSPSLPO
         u/nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798412057; x=1799016857;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8KC0yfNlASbBpFXip89lT3mMhb7GzPR1VikoDBrO2xs=;
        b=bNGuN3J8g4vy1i4uoR+hpoITwA/a19RQbH7S0Pd8ErTzqErFBAa/ra9bSH5z1h5gx8
         KC1HtmpCr8+G+3dx9NC5SpAZJt8L1UhcbxSSWs4OvXOoC4vKmIe1HdyMyu/uabfSVotM
         GnIvoJukfIF20DqQUyMkD/8lO59QU8bwY5a/1PwV9H2OaU7b1jx5OKd7Z2jtJhVndeqc
         axdBV4704lmUOCMLq+zYIhmlJ6UGZEw4VT2wSh+HI6f0A6z65rvjoEjjkgvAKQF962Sy
         aU4pEH2EC0Ow5lYErusWG3dUDLI7Bu3PM6AZaVRKB3IubG+9HL57Bv4vi3V0m/Tb0CzF
         8Q0g==
X-Gm-Message-State: AB4q+uFqNIQ1HwaV/rjACFcKIzEXEq3w5wjc0VNtGtqfYd6lgsDXbWU/
	M0S/X/Mf1L8Aak7/yT35XC9m4zSGAyHc7byqQf0gKDF4erw1Yy5pFTNb
X-Gm-Gg: AZFdTZfNwqNywBxLA09e2Esbj4ltaiIt5xihfDd/S7VA3nrvAlPmNEZlHypahYd2zxy
	nAyq7rsadXY7SNhxR8DotdpYpT7tD0v/jlam/VQHLygh8VfqhkH8ZzBPwQGGeLinfEreHfZxSZi
	9TSr+8hOmFGZJ18zpm1X+7sEKswc0dir7j0q/g9NclH4hR0CQgShcek3IdlXYL4n7qVLf3coLkA
	Cg4RKlno1hOZPNtqMXCBximlY/PXYbbYzwD7hN6cRg8Xjj36zUs3A7IXEATeX4ct9YWK+wTxl2x
	UbbEwRsmFBibQk25OkC1xYrZ+DoIPXIxmKQnUWKn3igw9IBHQDzMoZ17msKO4ey3wIcdTsU+tx2
	wCR+KHqKkQvz7J12e96CNXp2pDjqVPgRPBHKcDTobP37IdppRoXhhORjfKLWVPaXqKwi4XUmItm
	nqgCAhOhA3bWZ2proyWasm2RiAiuDANe1dFV6XtCxOfsZrnxjtaGmbbMFpXirBW2A4NOdbxequN
	opk1MMmKfekSSkQUpphSUqLnE6YogMBXD7B3wa2LXxF2A4ujBk2foiEUKZVCtz1Fnq3MdkVBmmr
	HTbxPdUzDKN5pICfAho0VzdAoG/EJUoGRtAzvIDL6Kpp2+9W1xQ3Qx4sOZb+hKxEkne6VKKZVP1
	larAr/9LVncXEbO8gVY8nFI1qFM084W45HBnXK5e1JwP/uaxKc0JLjH6vxQR0ly/ymiuxKgnjmD
	XTrHtwQkerLjOtBV+ZD7KFSDSSKVNST7ppxHlqkU6gFLvbhRyhN+mojOuJEHE=
X-Received: by 2002:a05:7300:fe0b:b0:38a:a795:b881 with SMTP id 5a478bee46e88-38b278b2660mr25071565eec.14.1798412057293;
        Sun, 27 Dec 2026 14:54:17 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24cecsm21165178eec.10.2026.12.27.14.54.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:54:16 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	James Hsiao <jhsiao@amcc.com>,
	Rosen Penev <rosenp@gmail.com>,
	Christian Lamparter <chunkeey@gmail.com>
Cc: linux-crypto@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v5 1/7] crypto: amcc - fix missing DMA memory barriers in descriptor handling
Date: Sun, 27 Dec 2026 14:54:06 -0800
Message-ID: <20261227225412.63191-2-rosenp@gmail.com>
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
smp_load_acquire() in the handler. The handler can then read pd_ctl
while HOST_READY is being written, so write it with WRITE_ONCE().

On the completion side, crypto4xx_pd_done() reads the descriptor and
result data right after the PE_DONE check with no barrier in between.
Add a dma_rmb() after the check.

Fixes: 049359d65527 ("crypto: amcc - Add crypt4xx driver")
Cc: stable@vger.kernel.org
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/crypto/amcc/crypto4xx_core.c | 44 ++++++++++++++++++++--------
 1 file changed, 31 insertions(+), 13 deletions(-)

diff --git a/drivers/crypto/amcc/crypto4xx_core.c b/drivers/crypto/amcc/crypto4xx_core.c
index a2ad8cf1d2d5..3fc30a9e69e3 100644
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
 
-	pd->pd_ctl.w = PD_CTL_HOST_READY |
-		((crypto_tfm_alg_type(req->tfm) == CRYPTO_ALG_TYPE_AEAD) ?
-			PD_CTL_HASH_FINAL : 0);
 	pd->pd_ctl_len.w = 0x00400000 | (assoclen + datalen);
-	pd_uinfo->state = PD_ENTRY_INUSE | (is_busy ? PD_ENTRY_BUSY : 0);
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
+	WRITE_ONCE(pd->pd_ctl.w, PD_CTL_HOST_READY |
+		   ((crypto_tfm_alg_type(req->tfm) == CRYPTO_ALG_TYPE_AEAD) ?
+			PD_CTL_HASH_FINAL : 0));
 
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
2.98.0

