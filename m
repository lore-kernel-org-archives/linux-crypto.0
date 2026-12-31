Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798702610;
	b=miAqjZjuYAW2GeGJZyqvk0cyDANEONasMa2DVatK6GOllwjDkHj+8f0Xtp2qDRj508Yk
	 +FK4Lu/WFNMMHHGMCUvgl8PKQS/P7KhvaEwuRxTr0PUa2i6aSvXT6tFUawUhyEXN9On9w
	 45DKgo4EzIRmnejBtpmyiNpYNybZrcnVuWKTBbEgs3q54st4YuQuon9qTIamahIRsw7oW
	 fHOgtyOGTTIZDBn0erZMB2H9fCW8Y0Ua3qcyx0CMQ/1RqngdADxI+rakB7CxNjxBifwyy
	 UMRiH0yJNGB2GK9+fh0yUYsOJQLXmq+piVfcvc3Ybuny5CeiGXbvB4XxiEislxnz9vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798702610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5DQBDvtxVCTE3Qoerrbim/Z9KQv37gg3RS5B+E59kpA=;
	b=U7K+qxiqLLtKVorKDgl03J8YQCx4HEN8g8bwdGvrn25GW6RAFq4ABQN5AqivRM7kk8Ms
	 21kPYQkGkVbU9P5kibPFO13tZC4te5s4yg93qxWqawXzJ+JD09OOEGfn6isyvK1NuN4mw
	 QhkV4aUFs3oeDxMCS3No6+skQZdGDtXh45qSpsf5ExQgihRWuL7ZC2wYLRgoIWkXeko4Y
	 QzLhm5quHBSRPjvscLkz5zoi5tVgIfNAzU+UomiDyDfu4wU7LxZHyd1TPKzaL3m/TM3Og
	 4fEt2HqSOleUIjU8oai7N0O1MpYi7AmMAG9ttrOjohh7Gv6PLDv63eU/2Mp9B/IxAdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZvCDNBqx;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2682606A31F
	for <linux-crypto@vger.kernel.org>; Thu, 31 Dec 2026 07:36:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2682606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZvCDNBqx
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce46f965939so1799466a12.2
        for <linux-crypto@vger.kernel.org>; Wed, 30 Dec 2026 23:36:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798702609; x=1799307409; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5DQBDvtxVCTE3Qoerrbim/Z9KQv37gg3RS5B+E59kpA=;
        b=ZvCDNBqx7w2/bcQXYKmRX6qpcCbi39CvWts9QsUW75Ef69dLdVNnafTREIOUJn5mcH
         mxElFT/9SqF0IBnquq7L1c9iAP5G9lJaKfE7iWkSyHTeVdC23OJ4F8Q1tacM0V+qKPsl
         hkgA1sskRW6YNoBzIBbso81V4h8wMqpb+Zy5YdtpFkKIi4HTALUgUmHVrKtIArCVTqvx
         pcNvzrNJ3FpjzZIxiUq6Z5HVkD4bdB/Tn/PsAtgS7Fga9SDimGK/CAEZR4YmvEAiIS1a
         a7E/bBqIdn+R5Zd5jvAkBdt8OnuTqtGT/oXPk7767Pb4aS7qzUW8erzj+yQ5DV7Ub+/z
         COOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798702609; x=1799307409;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5DQBDvtxVCTE3Qoerrbim/Z9KQv37gg3RS5B+E59kpA=;
        b=2OB+uVipQ42qZrflqd0t9VzRHGZ0mz69U32cZm0Igl7q19hc0tHZy5dwlFPpN4oxbY
         lQRzgx7vXAkgQcLXswRmPuf974nkEY7Sb+KmW7zazr4/v7MRVPxVHFLG9knZgm2b/rRC
         oOYzBahciVVEUlmgVomR9pI2UK3U0iFGcXlYCEiQYHszEnhq9iyCWkR/qGLSjy+tnCzc
         ww/fleo8RtdJQexyPFb3GwRAWBl1p0hevuIvRCoT7QJ23mwpTE78E/e76QGLm7DM6AbM
         9pE4KuUGnYZ9mEGuu/+ZpNlO/dORdXmim45w0MTQQt1yyh0JV6TRBNyshHvSswCuAlMY
         j5bg==
X-Forwarded-Encrypted: i=1; AL+hErE7Zpe5JfQMxtUN08+cnN5CXSUgZji6GGWTw9qGj2DfsYZC2UXyn1zTzpad2tp4lql5fINUtdp+MlqGyns=@vger.kernel.org
X-Gm-Message-State: AB4q+uGc9qr4cYCYGiJHSwcs+Zi2Gl6wcMXqp+vvw4ioJmzk9WMlzMOO
	Rh9GeKbZfEzKaF35635Wyz84b8m2l1SHsYoArmJximwz53+telGQ9kWB
X-Gm-Gg: AZFdTZf+1IWGxDOkYM7oCkwFiwkvOvB8b8pYmeCzCkeg82BFb+hghDcCec7AkwwK1/R
	4Pa+/UdgSZh/loCBDaKH114dUbPHgSANY0G3HVOw6Rx+4v6WKYUu8AWDFuwvnARznitEOTI5AvM
	NXiGN5Fpk1bTk26HgC+qugInQS8uF9p/eUWX46vvicee4u7xEX/e28qXy7xWBF0k1xEBg52V3dn
	8q6/irtTdvpxTG+Yu/ISdANVqxs+iZMCARQiVXxg5h9jsYPaOrCCXrAkc5fWTgYZWWrcuulkDCf
	oovdOzPZiP5WmRzEqvbcC0gKYgqYXPLSGDvIOZvTCtRemAiRkcyn9cigUdqdUyg42PfkXzgVD1f
	f4IxjAOsM7abes3n+DLTY/p7TmwA509c4h1bPQcTRIy7/ypLakJiOlJWfTlU2AwAG31DBHVdjpn
	2rdlSoa/eoCXYceVTIbO0e3slpEEMDwBwQGLRXzVy+T6wXiNDIvrNFTku1Jra6gIPY2mAtm8+i1
	omdg4u8Hv2FsfkUxr+7SAYSvfh2HI4EORn+Z2jhfCr/6cmoVqQvcs8ZSlZjR9WmoKg8WZdJ61R/
	qPPunn3aFhJPd4/7XyBSwTJFooj9tB57vcg=
X-Received: by 2002:a17:90b:44:b0:3b8:af5a:a9e5 with SMTP id 98e67ed59e1d1-3bbbb22701amr20841395a91.10.1798702608959;
        Wed, 30 Dec 2026 23:36:48 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd1ef9af6sm25885463a91.1.2026.12.30.23.36.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:36:48 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Corentin Labbe <clabbe.montjoie@gmail.com>,
	linux-crypto@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2] crypto: atmel - quiesce hardware and free IRQ on remove and probe error
Date: Thu, 31 Dec 2026 15:36:42 +0800
Message-ID: <20261231073642.2235982-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-293623@kernel.org>
References: <20261231055319.2177693-1-0xbeac@gmail.com> <sashiko-outbox-293623@kernel.org>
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

Hi,

Thanks for the detailed review. All 11 findings are valid and point to
real problems with v2's late stopping and forced timeout-abort design:

- [High] crypto: atmel-sha - -ESHUTDOWN on stopping wedges atmel-aes
  authenc
- [Medium] crypto: atmel: authenc_schedule() ignores -ESHUTDOWN and
  wedges AES

Agreed. In v3, __atmel_sha_handle_queue() reports pre-enqueue rejection
(-ESHUTDOWN / -ENOSPC) via an explicit rejected flag so
atmel_sha_authenc_schedule() invokes cb(aes_dev, err, false), letting
atmel_aes_authenc_init() clean up AES_FLAGS_BUSY and aes_dd->iclk via
atmel_aes_complete() without double-calling the callback on synchronous
paths.

- [Medium] crypto: atmel: quiesce() polling loop and late stopping
  starve remove
- [Medium] crypto: atmel: early -ESHUTDOWN in dma_start() bypasses
  complete()
- [Medium] crypto: atmel: lockless stopping check races with
  terminate_sync()
- [Medium] crypto: atmel: quiesce() timeout abandons requests and DMA
  maps
- [Medium] crypto: atmel - missing stopping guards in SHA/TDES DMA and
  PDC paths

Agreed. Rather than polling with msleep(20) while open tfms can keep
enqueuing and then forcibly aborting mid-transfer on timeout, v3 sets
dd->stopping = true immediately under dd->lock to reject new external
submissions while allowing active and already-queued requests to drain
through their normal completion paths, waiting on a completion. Because
in-flight transfers complete normally, the early -ESHUTDOWN returns in
atmel_{aes,sha}_dma_start(), scattered mid-transfer stopping checks,
and mid-transfer dmaengine_terminate_sync() are dropped, avoiding
leaked DMA mappings, unrestored sg->length values, abandoned requests,
and TOCTOU races on multi-fragment transfers.

- [Medium] crypto: atmel: post-unlock tasklet_schedule() races with
  quiesce()
- [Medium] crypto: atmel: quiesce() misses in-flight handle_queue()
  callers
- [Medium] crypto: atmel: dmaengine_terminate_sync() is unsynced on
  at_xdmac/hdmac

Agreed. Verified that neither at_xdmac nor at_hdmac implements
.device_synchronize. In v3:
1. atmel_aes_complete(), atmel_sha_complete(), and
   atmel_tdes_finish_req() move tasklet_schedule(&dd->queue_task) under
   dd->lock and only schedule it when dd->queue is non-empty.
2. dd->active tracks in-flight handle_queue() callers across
   ctx->start(), async completion callbacks, and submitted DMA
   callbacks (incremented before dmaengine_submit() and decremented at
   the end of atmel_{aes,sha,tdes}_dma_callback() and
   atmel_sha_dma_callback2()). quiesce() waits until stopping is set,
   *_FLAGS_BUSY is clear, dd->queue is empty, and dd->active reaches 0
   (with complete(&dd->quiesce_done) called outside dd->lock), so DMA
   callbacks and process callers are fully synchronized without relying
   on dmaengine_synchronize().

- [Medium] crypto: atmel: quiesce() *_FLAGS_BUSY check can underflow
  iclk

Agreed. v3 drops the *_FLAGS_BUSY-based clock disable in quiesce(),
tracks the active request's clock enable state explicitly with
dd->clk_enabled, and releases SHA_FLAGS_BUSY via atmel_sha_complete()
if atmel_sha_hw_init() fails in atmel_sha_authenc_start().

I will send v3 with these changes shortly.

Thanks,
Yuansheng
