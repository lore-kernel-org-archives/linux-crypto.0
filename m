Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239284;
	b=S9OrPIEl4u4bDKTzq/VBiLHVkRk5eoUxbDMIqG2QJTDkU1ZB2yIJ+s6rfZEAMOiwsnRH
	 T0nOTubUorN69oce+BftUgv1JCDkwMekIy+OIQ3+lt8E/sSFnrPJtOuEQOONXuCffKjT7
	 jp+0rYdGj7toKmuDuZipgK4H3C/xBueVZvRinTzoGUjQjykzQmUe3miT0koJN1HHZEd5R
	 7W2wu9OxORwaJ60JIkHtUNbJ1YkNlgcE5SvBCbcGD8aGLPotCJit1zyNsUyWO0+0qA+Nd
	 88bun5MpAYUqFyUaXTjZrtam007oplIcLFVovhkrf8cOPnc8L/GYdIt53Mm28rNdTTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239284;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7kMvKUdQvEmgliU0hrA17C9L1C2TlZYJb4uV7Mog67c=;
	b=UNcNkaW1tnR7hIT0CMC44s5GIXBqGtJJhVsXDbdvQU7D+ER2yskcdeCiwM1qHMldaSuX
	 faqP5DnJM9lwpEqq4z1uNz/eXdfHsKYLr9trzYl15wazkox9Wycv/BNxnmsBfBR4LbgPL
	 nC5hSic8ms9c/6fhoCHNthkDmTN5QR5OKTaSmXQ8aqOxNqZGx5tHlkdIwy8/Rk1wlkifX
	 EUsE1VTQavsQxf7JRgZpndCbJElxkJIN5e+RUdy0LflWvzVtK/eEMAfnkGYHydhktaotA
	 3bDgAvpUWVgJNXfg3N4CfcOlzUREN6b1GVX32wroAJxMPwAheZ5HS990bk55Vp9G38A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pusz3LFt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B56A6073954;
	Mon, 14 Dec 2026 09:08:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pusz3LFt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7DD01F01D7C;
	Mon, 14 Dec 2026 09:08:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239284;
	bh=7kMvKUdQvEmgliU0hrA17C9L1C2TlZYJb4uV7Mog67c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Pusz3LFt8LBXrpx8uMnkYdqlrRFS3AENdr9LFiEnyom3B/VCT4Ql6I8go4O/FbTxu
	 bFPxp/oYgTX0ugNq+X8mDfvegtSoSLfxMNMXIvCUZKZdmPCrMW/UNePGnIh+MUkkph
	 tU47bT/uVn0ZcDUnaCBpawrZ4tq4fiDB6HA6AMsdgK4LMW92voE32Y5hKLnJJCoR6G
	 6yLEotbSVl3Yo8sWPoMUXiApabjlIJ0g+kddNJpV9fMV9T1y2JH4PArBt8QxzqZTOt
	 P0FhnueHvoiVx1zgw44Sy0OJtaw4OrincF+FCI5z0H+ofZi17KyliUqdBD1oS0ucLQ
	 ECQtZQz9Qrshg==
Date: Mon, 14 Dec 2026 10:08:01 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Herbert Xu <herbert@gondor.apana.org.au>, linux-crypto@vger.kernel.org, 
	"David S. Miller" <davem@davemloft.net>, stable@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] crypto: sahara - init dma_completion before the IRQ
 request
Message-ID: <20261214-able-skinny-swine-85f7bd@quoll>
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
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212034450.2879930-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 11:44:49 +0800, Yuanfu Xie wrote:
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
> 
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof




