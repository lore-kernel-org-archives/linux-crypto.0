Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239280;
	b=EAcXX70gIn+NvH3zkOhiQI68Aku31pmMAVrScbN+sC9+2+cuth7tLiqZKRZaaRReEmIe
	 5taezoqzPpoFT8pwpcOQZPPX2Npoim75ArDiTWezzwHj/DR9nC5HMGapEBHvp3G9KJZdk
	 dUKp3XmgCcMF/I8y2cLYnnkLHSLWg43jIbjU+ihtJd77VGRZWKrR+Kz5phOGg/qN9iD4W
	 +7GWfzFN1UxTtS984G/cspq7AeVi/dshtCDjrQsRyBN1D4pmRuob2zNtJqrpZEvICp7Vy
	 C6UoI3kFy3B80VicoBoQHTeX/Pi14DIf+ip5qd11EHSnbcEjBGbs5bOANqK3iuqqSfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239280;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=OB5TID4LQ6ftxvKclPg31Xjhn12qllqESg/Jds89kwI=;
	b=BGEhyLmbEvtD2xs3etTvXNryXl7cqp6/gnHo4RyqcY8ZbBU0Oanv+h9rfBHwKi+hAE9x
	 AoUm5AZgux0/m4S8vJCBVePOKoRFAWSIEFBVb56qTQPU1wKJS3JHSKblIvjVf+HcQ9hVL
	 gR3fkcRND+C6rhzxMlBd3djjuZWxmX6rP3NTnogDcsoOIwHf6PKMH1b9G6jPpXxz7qOAw
	 Widv0iP9/i/tX9tWQwZnoJ1/1uWknhGFvrwLuw/KwZ9GgjyQrBZHpC36StUiJRy0arsxF
	 e82jWVDqeLPHRFKMqsp9J3PYIoJvJBHy+5mG6B/fqaf4dFXkam+AAZD67J35CtuO0VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ms08GLv5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AEF4606F0FA;
	Mon, 14 Dec 2026 09:08:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ms08GLv5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C6241F02808;
	Mon, 14 Dec 2026 09:07:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239279;
	bh=OB5TID4LQ6ftxvKclPg31Xjhn12qllqESg/Jds89kwI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ms08GLv5BNaqHcXhKkuDSJm0Uh7jTGQhd6tBOgWIM5TsD+Dby+j82tMBVc9HyYbqB
	 Kv6SjfQbYisuGxkVwNGPdxMYcfVZNd1DUqfabAeFhVV8aZKeLnKrjMEd1Pn/nx17vH
	 pBl00RnFCtBwIOMWLvp5lfBBHo//zj9xYSYGP3OAAXSYlNCMGSF6O4X8ka5+eY3HSl
	 gRr+pXdXmudRmwhUvVRN5yuyNxM01DmG3ii7T8D5zbtw5HKz3iI08whwMH0TCsc9Wh
	 y+lNwAJF+90jOMMxPv+mVjxsrR0EDrth1ao87Er4QdqLqSUrkn9rpcYxapLXQYoqir
	 pBaXYUZpa7o4Q==
Date: Mon, 14 Dec 2026 10:07:57 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-crypto@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Vladimir Zapolskiy <vz@mleia.com>, stable@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Herbert Xu <herbert@gondor.apana.org.au>, linux-samsung-soc@vger.kernel.org
Subject: Re: [PATCH] crypto: s5p-sss: init tasklets before requesting the IRQ
Message-ID: <20261214-smoky-judicious-caracara-ef8d7b@quoll>
References: <20261212034427.2879391-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261212034427.2879391-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 11:44:26 +0800, Yuanfu Xie wrote:
> s5p_aes_probe() requests the feed control interrupt at
> drivers/crypto/s5p-sss.c:2221 and initialises pdata->tasklet and
> pdata->hash_tasklet only afterwards (:2234 and :2247). The action is
> published inside request_threaded_irq(): __setup_irq() stores it at
> kernel/irq/manage.c:1796 before the call returns. The natural window is
> only the rest of that setup and a few assignments, but
> s5p_aes_interrupt() can run while both tasklets are still zeroed.
> 
> pdata comes from devm_kzalloc_obj() (:2142), so hash_tasklet.func is
> NULL. When FCINTSTAT reports HDONEINT or HPARTINT, s5p_aes_interrupt()
> sets hx_end and calls tasklet_schedule(&dev->hash_tasklet) (:752-753).
> tasklet_schedule() only tests TASKLET_STATE_SCHED, so the zeroed tasklet
> is queued and tasklet_action_common() calls t->func(t->data) through a
> NULL pointer. The fault is in interrupt context, so the oops is followed
> by a kernel panic even with panic_on_oops=0. Reaching this needs one of
> those status bits set when the line is unmasked, for example left over
> from a warm reboot, kexec or a rebind.
> 
> With the unmodified driver on 7.4-rc6 (KASAN and lockdep), an interrupt
> delivered in that window produces:
> 
>  BUG: kernel NULL pointer dereference, address: 0000000000000000
>  #PF: supervisor instruction fetch in kernel mode
>  Oops: Oops: 0010 [#1] SMP KASAN NOPTI
>  RIP: 0010:0x0
>  Call Trace:
>   <TASK>
>   tasklet_action_common+0x187/0x200
>   handle_softirqs+0x133/0x5f0
>   run_ksoftirqd+0x33/0x60
>   smpboot_thread_fn+0x156/0x490
>   kthread+0x1dc/0x220
>   ret_from_fork+0x3ca/0x530
>   ret_from_fork_asm+0x1a/0x30
>   </TASK>
> 
> Initialise both tasklets, both queues, platform_set_drvdata() and s5p_dev
> before the interrupt is requested. The hash tasklet and queue are
> initialised unconditionally: the handler schedules them whenever hx_end
> is set, regardless of pdata->use_hash, so leaving them inside the use_hash
> branch would still leave them zeroed when the hash algorithms are not
> registered. Kill both tasklets unconditionally on probe failure and
> removal for the same reason.
> 
> Fixes: c2afad6c6105 ("crypto: s5p-sss - Add HASH support for Exynos")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/crypto/s5p-sss.c | 27 +++++++++++++--------------
>  1 file changed, 13 insertions(+), 14 deletions(-)
> 
> Tested in a QEMU guest on a 7.4-rc6 debug kernel with KASAN and lockdep,
> with s5p-sss built unmodified from that tree and bound to a stub platform
> device that reports HDONEINT. The natural window is a few instructions
> wide; a kretprobe on devm_request_threaded_irq stretched it to 2 s so the
> interrupt could land in it, and no run without the kretprobe was tried.
> The unmodified module oopsed and panicked in tasklet_action_common() in all
> five runs: four with CONFIG_CRYPTO_DEV_EXYNOS_HASH forced on for the build,
> one with it off. With this patch applied the test raised 11 interrupts in
> each of two runs, three of them in the window with the option on and four
> with it off; both completed with no report. The unpatched and patched
> modules built without new warnings on 7.4-rc6, with W=1 and with the
> default flags; checkpatch --strict is clean. The patch applies to master
> b3b75d4f18c4 and the order is unchanged there.
> 
> A reproducer is available privately on request.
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




