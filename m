Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798696301;
	b=jwjRtOAVLnhGkwzGpUm+kLHXwa1oYvsIJINDIHBzpr+wzI4f6GMX4qKyHwgREEJeHQ7j
	 8lX7JswWop36vQzhcju2q60as7aiDCxaMvD2/OKxDrttLVMiCxcW8uFs4piu4y25tB85h
	 1ColNJ2AEz8yzeJD1iIawRDTE0Nk5ol1ulYS7CuACyBTAa74IwKAErG3ZF3wyu1qCM5K0
	 aJVNsmA0g8cHajJTe7jfp0/f59vYu3v2D/WrxxbmvGFWOqhDJeO+65a0yp9vyNxC451x5
	 au4wPWQB2vH2motiZAI+CCTbyPAr9qc+UdoTnP6xCZTRP/squyUYTdjbHws8Pvf3Ffw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798696301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zLoV1YjyRi/v2SRDg9rH8glWOqWVSvJIL+QToXRVoQw=;
	b=mtyjgHKjHctmkCWbIWeDwcgW9vGCgX+A5j3ANHnVOLtFsenG/lILtnBPkMLJ2izTb5pn
	 gmP5os0pbyoPZHZTA3L8jqbH7hEE/PNFV6FX4OZwHX8MSyBNLWl4M1jtFvbOCfVQ6rEUT
	 aWZQO+gRto7j/rTegfSud++pWTutaoM4GOf08o4BJTcEsZyhnqYuDKBT0UdHc36GEjy0d
	 DX7EYv/s/8XNA94weHZVbMxnkmQLG7vN+yFNooLC0BIZnwQrkdAQ2k5lcHMZoh5rrf1vL
	 wj2WZELBrjotyaTJEAZ6DMFCH7fAIR9yfWLnvQugzk+63K9vIMXrOnFcZ/KmdbiC+rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CookVV5Q;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97C0F606A31F
	for <linux-crypto@vger.kernel.org>; Thu, 31 Dec 2026 05:51:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97C0F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CookVV5Q
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33fb4680717so15757070eec.1
        for <linux-crypto@vger.kernel.org>; Wed, 30 Dec 2026 21:51:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798696300; x=1799301100; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zLoV1YjyRi/v2SRDg9rH8glWOqWVSvJIL+QToXRVoQw=;
        b=CookVV5QuQUhFelAEIq0pF6N+CjCD8//2iLhW2y4t0f+K1VeMyahTW3ykOhYrWKY2h
         taLdk4w+9vO69QGFIjO2rHKiZQ79d7Y6YgScgr+uiwslE7wkPgMMnSArNM2kbWdA2djS
         dFKgy9GHCY9YKtDKFJBFhNOySqh70Y+oGYC4CgL5/XprCmeD47CQp4eOWtD6GgpAJHzq
         U/vxE4p7BzrD8bfmWV6rHt6TAUgvzj+I+c+FatNxJNo/7bEwThi/dFdlj8rFCssgVrnP
         pYvhQhkJWZSTZoQxvu9nSnfQolux+BRIH/h9hkkJVlV6xS1O3WPqEJ4LQPED/OwP6qAp
         skAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798696300; x=1799301100;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zLoV1YjyRi/v2SRDg9rH8glWOqWVSvJIL+QToXRVoQw=;
        b=xtdpTCgkvhj3tMu/tuBI1HR6JZubWrOAFdsIjcKQ71CfCTaCqYQai+SNn3iQdxcbSS
         DFPXpXC2sGhQMsG9MWxsx/8qHOXDgMKOALyeo4gBE2TapgI6OP7WnV9ESUqLvjYV2Q8U
         oz1V92C4u0W5jUExmAeGUUX1GHkkcbclvMuhbbVfBjxR1gkzmoanJSUr2X0Jz6qR24Y/
         ITNqe58QTSF5TCj63UNSiVtwOQ7374k7dNT3XqhbTImvaGkrquUqdyzci13xY3aQmm5V
         mUIWwTZ9a6e/p42rAFUtgmwweDLbPtBsp9YTsMHImG3XIsQTJvNlKFr6PunjGrZwRUVo
         s9Kw==
X-Forwarded-Encrypted: i=1; AL+hErH69ONZ5WJuHv1LcagxFnTj7CpbRnJqtj4c+m+zgIrl0gv+CNzQ/JBvGqpuiSPqAH4VVo4Q4hpEpjVLMhU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkhHBXi1NvKe9HxAv0PhU/IPzONbxVzRbCs8soaB5C2Mh1Lp6U
	GA8CAmc9tbi+dKwu5sQz1hXMs62gerl5LS5oGX8QhMfEfYHNzS3Urk2s
X-Gm-Gg: AZFdTZdnLxf4xSh9BKNxCjNkvfEY41DPRqEULjQFye4ZVQZY9ir/RYdvFoU0vgJQQLU
	DDbmS9Vglwh/Tm8jfavEmHThk6RB0ReRQZTQigdAPAu/kyuez81BLC8/OgVNQNIg8to9pdqh1NP
	Sy44xlY4XhLCoSvR0Lpv4XICWD3SKCm1YYPBRN416mEFLkPJnF7z6XF9fJnZUKAObW0athn2nX+
	FFrAzjnRzXs6EgHgxpMQaoDHMtarBFeeZ6OLJyUa4QYwtN+9Gpe3kyn8EXiTn4FkRZ+TpUN0wTd
	y8q31JGFPpT5Lwgw13PViR5xuzk9sL04x+Zefyhu+66aOgbh8UJv/mrhm+Ue68b1bo/EvxPWH2O
	aSGOwc9+wsoS1sK5RYIF9hnpKRON5NxwbmEglEh6CebDTxnBOko/G/Re23MGsSsNXdy/PKKlbZF
	0qtJ7YXRTTWRLYthJl5Sjsh+Rx5mOAAFjUMH7Pl5BUBcjymrIhp6J+y0CME/ExaNTwcHk7SE6wO
	Zu30oVmcqgOxwyczTyYOGvRr/se1UTjRf4lPRUEh34jUpd7JvLj+XN2pFv1pJdqVfKUF+I+346t
	k7h4DY4oaEX1ZHkgHacVkeJQIGsUUnjCVlw=
X-Received: by 2002:a05:7300:2302:b0:377:678:2309 with SMTP id 5a478bee46e88-38b2790fa5fmr42575310eec.15.1798696299472;
        Wed, 30 Dec 2026 21:51:39 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38bfd67a38asm90318100eec.3.2026.12.30.21.51.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:51:39 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Neal Liu <neal_liu@aspeedtech.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	linux-aspeed@lists.ozlabs.org,
	linux-crypto@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] crypto: aspeed - free IRQ before tasklet_kill() in aspeed_hace_remove()
Date: Thu, 31 Dec 2026 13:51:32 +0800
Message-ID: <20261231055132.2176587-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-292995@kernel.org>
References: <20261230153507.1757728-1-0xbeac@gmail.com> <sashiko-outbox-292995@kernel.org>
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

Thanks for the review. The finding is valid:

> - [High] crypto: aspeed: freeing IRQ before crypto_engine_exit() breaks
>   teardown

Agreed. aspeed_hace_unregister() does not drain requests already queued
or executing on crypt_engine_hash and crypt_engine_crypto, and both
engines depend on aspeed_hace_irq() -> done_task to finalize requests
and clear engine->busy. Freeing hace_dev->irq before
crypto_engine_exit() stalls crypto_engine_stop() for 10 seconds per busy
engine, skips kthread_destroy_worker(), and leaks streaming DMA mappings
while devres tears down the buffers and device state.

In v2, I will keep crypto_engine_exit() for both engines before
free_irq(), tasklet_kill(), and clk_disable_unprepare(), and switch
from devm_request_irq()/devm_free_irq() to plain request_irq() and
free_irq() since aspeed_hace_remove() always frees the IRQ explicitly.

Thanks,
Yuansheng
