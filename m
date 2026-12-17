Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510139;
	b=5kfevqNy51STcbhelLoYp55hmgZchYQwBBpfnmDCfJNPs+AudEUf0ktqj3Uz08L0FJrj
	 1h1mEahyLumIvvAQoZbjbSnoDKX7Q/2T9z2h7b7H7fvemo6rDZcDDcwlR7VQBXCukkc7t
	 vX09mQmmRT3AVE9d5OV8usgcQp1IqpuCskzcjDZEUVRK1MkvFoqr55Bc2U5cpgUsp2LbS
	 wllVtQG6h3vGD9iKNeW/17QE5mdegdaoqdGDei/7tBHNKquhzU5TjLnkjv2VVf+SrMlyd
	 V4k59x7YRXzo2bPc72rGORrX+OlLsZNDu0JnzbmbhLpC0pTo3vK0jrdO25jHaYx9kRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510139;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=fsbMyT7VtZ0JphKHVuYb2VJUGaIPSfe8A94cgJODtl0=;
	b=pxPFTZwYyqIPoHSTnrMwk9pfOaWIPMyGMudo2wCf0i7xOmdT9x6l8tt4WhsSS7TcuuiF
	 5SEYXj1kkTQCByyap4JmPeRVxTFoDDAGgKakmRwSk4+yADesuA0IiALBqmutNp1c2ZtbA
	 27EdsyzcxkPvjujeJQKTm+rrplO7Lsvt+F7K7D5XqeubYKkLO7im1Yh6xY9sYbFn6jMlV
	 HX10FalGhU82t+WBXsxB5CryprGXkAPR9lq6HiCiYDcFRJ9yDrRUpF9b1W2Zb/+BopgrT
	 jZ3CaCfouKPZEcplqq5V3dxZvOeEl6NpCZwOX9goHiufSLs7tIzv/q289irQjK0Npzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b="I4YP/Fev";
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69C21606A31D;
	Thu, 17 Dec 2026 12:22:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69C21606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=I4YP/Fev
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=fsbMyT7VtZ0JphKHVuYb2VJUGaIPSfe8A94cgJODtl0=; 
	b=I4YP/FevGdzq5FKc8DaPprV9ccaN+rX/Jc3dFhHRcGoo9ZFigVP/RvIrp9Ba7YWZ/viv5c50sAq
	NTmd3vNJ1YCfptet6OYn3+wwpr0EVeG1OMVR07lzzPQtta1zEu89pquIHgDSHfmCM3m9h9wqmxHUD
	Qucd6boEzJUnwLEXpvWVtnfbVFrOgsUUzO9Zn/0jiJWL0AOzedjXGbMa76U9pA4Vy61jCH40LteeP
	w4ki55wAYpjX9zCZG/MYGJjaDrbi5tyyBoAGWMpwZUwXLhe3i4CWh10dkhDucd8/d3PjMbczBrUvW
	JxOUsAkQo9PMsPFfR+vSWs5eo+iJNDOPiPVw==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xeAUv-0000000AKGF-2bJY;
	Thu, 17 Dec 2026 20:22:14 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Thu, 17 Dec 2026 20:22:13 +0800
Date: Thu, 17 Dec 2026 20:22:13 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: "David S. Miller" <davem@davemloft.net>, linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] crypto: sahara - init dma_completion before the IRQ
 request
Message-ID: <ayPT9U23XrIhdgB4@gondor.apana.org.au>
References: <20261212034450.2879930-1-yuanfuxie@stu.pku.edu.cn>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212034450.2879930-1-yuanfuxie@stu.pku.edu.cn>

On Sat, Dec 12, 2026 at 11:44:49AM +0800, Yuanfu Xie wrote:
> sahara_probe() requests its interrupt before it initializes the
> completion that the interrupt handler signals:
> 
>   err = devm_request_irq(&pdev->dev, irq, sahara_irq_handler,
>                          0, dev_name(&pdev->dev), dev);
>   ...
>   init_completion(&dev->dma_completion);
> 
> at drivers/crypto/sahara.c:1305 and :1371.
> 
> devm_request_irq() passes no IRQF_NO_AUTOEN, so __setup_irq() starts the
> line up and unmasks it before it returns.  A device that raises an
> interrupt, or one left pending by the bootloader, is therefore delivered
> while dev->dma_completion is still the all-zero object that
> devm_kzalloc_obj() returned at :1288.
> 
> sahara_irq_handler() (:1209) returns early only when the status register
> says the engine is busy (:1220); any other state, including the idle
> state of a device that has not been started yet, falls through to
> complete(&dev->dma_completion) at :1226.  complete() takes x->wait.lock,
> which is zero and not a real lock object, and then calls
> swake_up_locked(): list_empty() compares task_list.next == NULL against
> &task_list, so the list is taken as non-empty and list_first_entry()
> turns NULL into 0xfffffffffffffff8.  Reading curr->task from there is an
> out-of-bounds read; in interrupt context the resulting oops panics the
> machine.
> 
> An interrupt delivered after the line is unmasked reaches complete()
> on the zeroed object:
> 
>  BUG: KASAN: out-of-bounds in complete+0x5f/0xe0
>  Read of size 8 at addr fffffffffffffff8 by task repro/84
>  Call Trace:
>   <IRQ>
>   complete+0x5f/0xe0
>   sahara_irq_handler+0x56/0x210 [sahara]
>   __handle_irq_event_percpu+0x115/0x430
>   handle_irq_event+0x59/0xc0
>   handle_simple_irq+0xdf/0x100
>   irq_sim_handle_irq+0x165/0x170
>   irq_work_single+0xfb/0x110
>   irq_work_run_list+0x46/0x60
>   </IRQ>
>  Kernel panic - not syncing: Fatal exception in interrupt
> 
> Initialize the completion before the IRQ is requested, so that any
> interrupt delivered from the moment the line is unmasked operates on an
> initialized object.  The initialization only touches dev->dma_completion,
> which is allocated earlier at :1288, and depends on nothing that is set
> up between the old and the new position; no failure path in between needs
> any additional cleanup.
> 
> Fixes: c0c3c89ae347 ("crypto: sahara - replace tasklets with kthread")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/crypto/sahara.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> Tested against a v7.3 kernel built with KASAN, lockdep and DEBUG_SPINLOCK,
> with drivers/crypto/sahara.c compiled unmodified as an out-of-tree module
> (a small stub supplied the crypto_engine API, which that kernel does not
> build) and a kretprobe holding probe() for 3 s right after
> devm_request_threaded_irq() returns while a kernel thread on the other CPU
> raises the interrupt: the report above appeared in 4/4 runs.  With this patch
> applied to the same tree and the same trigger, 145-146 interrupts landed in
> the window and no report appeared (2/2 runs).  checkpatch --strict is clean.
> On master b3b75d4f18c4 the patch applies and the order in sahara_probe() is
> unchanged; it was not built or run there.
> 
> A reproducer is available privately on request.

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
