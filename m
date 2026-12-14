Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239280;
	b=lFQ65ysUnMh/nRUbeu1ndrI4ayo91S6tSUx8wlAU0ZCMSNjC5SsBmWO0a0kMTqq5boFk
	 uJGywHA4t6BEBHq2Tx+Vo4G1YC9Y+34DwJwlAaUvWKg7H0D8Qy15PkFWLWOYRb82zx6PC
	 u531ifu7E/s7wQpXyEhv20wLrhSCoyrNMEFgC/b7oXBnhu89MMPecC7Ufp0n/AdSPLC3N
	 NWWAkUySfwBAqBHOr0rW4iRK133Koahld6HakzPd7Q2nAAa9eIjXDfEtHvJRw8SLuiUl4
	 Cc4VaWIhpZwrQLU3Bfib63An3H1yq0LQ7n3AOd3ZwgXG72XuHz5tpKVyguUSeWn1psg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239280;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=y3AEhUQDebz9fJomPpM5a4R6jfWCQlo/Qc5Omv8/Vxk=;
	b=y9KmwOgC+wUM+rBHlaScBBSlxMJgtu7IDWdvg6TKizcJcp+3PT6x15z5xMAr5uCcGLkR
	 ZJxqtKj6qmtuwow8bhJnnnBKdkf+otADj8RfF1xxIFo4j1CDOtyFMahHcYtHbNq57RQWP
	 vHlBI2OaC+RE4g+gXx9ZJdBY/oxIcH4GDfcinkrp+U+sU6aB3aVmiaaXEe/ezF2R63HKJ
	 6joy0VjwrDzXkLRP6vyGrdE7RP4sDyd+s6BAnP736M/S2O/hJqYPDdKpiXi5GF9fWFkwm
	 jk76kJPg60Fx8ztIiR6KY3xisIbj8bacfJqOakWrY7uphg5WlbTLFHoqUOSS/AhAbCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nzOdW7Om;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ADD8606F0F5;
	Mon, 14 Dec 2026 09:08:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nzOdW7Om
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6841B1F02807;
	Mon, 14 Dec 2026 09:07:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239279;
	bh=y3AEhUQDebz9fJomPpM5a4R6jfWCQlo/Qc5Omv8/Vxk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nzOdW7OmiiDE20qz8D7oi1sxsgAHmcsPZiM8FvJlIE8XyECD8Tke9Rs3yB0LQSo5U
	 uG/cHv9B3EKTdz67MzRP3ZERlVE+NButlghRugYokGZsyv+EuHbmBeGjsKm76lZtq7
	 xIJccDAQkoI7bEqeiZMm9TAqja7K/ioSuzhCwDd5FwQH6RAM3sy3v2akpenVVG4HjE
	 2CaPNM8kakKGDVWnAs+W5VsKLP6m802V3K89bF4lF0jF/atUucTcbAOg7JkVEdI5HU
	 mDjGoN8akq1QFJddAAa/KGRJVRmP4xVXJ8v6qe+je6KsY+luEQp/5Z7uKrUybfAt6T
	 acSR072cjWWxQ==
Date: Mon, 14 Dec 2026 10:07:57 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: herbert@gondor.apana.org.au, stable@vger.kernel.org, vz@mleia.com, 
	linux-kernel@vger.kernel.org, davem@davemloft.net, linux-samsung-soc@vger.kernel.org, 
	linux-crypto@vger.kernel.org
Subject: Re: [PATCH v2] crypto: s5p-sss: init tasklets before requesting the
 IRQ
Message-ID: <20261214-topaz-chowchow-of-finesse-dddecb@quoll>
References: <20261212034427.2879391-1-yuanfuxie@stu.pku.edu.cn>
 <20261212-b175-v2-v2-1-fc367613427c@stu.pku.edu.cn>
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
In-Reply-To: <20261212-b175-v2-v2-1-fc367613427c@stu.pku.edu.cn>


On Sat, 12 Dec 2026 21:53:26 +0800, Yuanfu Xie wrote:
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
> removal for the same reason, but only after the algorithms that can
> reach them are unregistered: tasklet_kill() does not stop a later
> tasklet_schedule(), so a request still reachable through the registered
> ahash algorithms could reschedule the hash tasklet after the kill and
> the callback would then run after pdata has been freed. The probe error
> path already unwinds in that order, err_hash unregisters the ahash
> algorithms before err_algs kills the tasklets.
> 
> Fixes: c2afad6c6105 ("crypto: s5p-sss - Add HASH support for Exynos")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Changes in v2:
> - In s5p_aes_remove(), kill hash_tasklet only after
>   crypto_unregister_ahashes(), so no hash request can reschedule it between
>   the kill and the unregister.
> - Keep the v1 reorder: both tasklets and the hash queue are initialized
>   before devm_request_threaded_irq().
> 
> Link to v1: https://lore.kernel.org/r/20261212034427.2879391-1-yuanfuxie@stu.pku.edu.cn
> 
> Testing: v2 was re-run with the probe-window PoC: the trigger fired inside the widened window and the v2 module produced no target signature (the v1 base still oopsed in tasklet_action_common()). The remove path is not exercised by this PoC.
> 
> A reproducer is available privately on request.
> ---
>  drivers/crypto/s5p-sss.c | 27 +++++++++++++--------------
>  1 file changed, 13 insertions(+), 14 deletions(-)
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




