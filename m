Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510263;
	b=bYP5N6pfsx3E/etIgDakq3uDTLQJIuAbZNvjYmNXwIXE173ZosIdmxd8aL0pfmakvMpf
	 HnkOYQuE3f6qUTnxSkfKCzF+DqY6K2Cx+BSc4AWTwvxwd54+k5zq9vzCdbnIeHNdFQMQH
	 1fsWDwtL1C9p5HhUazYBrjkCmq4mI0HjR81j+J3bHrxLevex8uzhmzAScQ7p57NU13mmh
	 wsHh6sLauipLPTO/0tLaqTS+gCxrHz2vPrWTJMNSMIEk/OAYgKJDceY7UaI8s6Bv1aCGX
	 LInS3eHThNKDFXHJhxNXXbtTaGMBReV8GDcbS/aKC7A9QCI47HKiiwzArmGEI2yizDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510263;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ym5tEZOsGLD3m67Lv9YJ3fr8C0VVMa2MKfAfqIzpM28=;
	b=GuFe7ogEVSsdJmkqA4c/gA1s470bNM3w9HinAIP9C+sRXP5Hf8Z8uZn7gcGV+MpGQZYe
	 +y/guqgORFpkTGqz6jsDi9GbcjEikqtl/wRxPuSNHd1JthVtt3Caf9KTb7/IPTkyWIsJr
	 mM/ZHPNM0h2unT2DROVVpJC4IqVWWAm6VcFPNe3aamvKKRb0f6BgaFKIl64uNfFtUl3Uq
	 2O7CHFiydeTIchi58CeweBulbKo3349kRls197yb+ZX+nGcdBme79oCWok3eiQPhF5Vh+
	 qo8GDMg9WSBuuNCKuSh1nWzihJTPzxWMr+Rja/3e7K4ERI/fpJX+rl8UTLif8VeJrLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=VAZXqvaE;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19D2A606A31D;
	Thu, 17 Dec 2026 12:24:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19D2A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=VAZXqvaE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=ym5tEZOsGLD3m67Lv9YJ3fr8C0VVMa2MKfAfqIzpM28=; 
	b=VAZXqvaEpMbYgIyPQq+aSmS2qr6N/WubA7ba591U3/czrJVqwH6BFbwuy8b+X/KbPllJyVXmkQY
	mesdEhr7LNHq45jyc1NZcgFwe13lL0C9FiR3HJynBPsgJvehqveocz20Qi1I+/BPnEJTPahNEzo4k
	hUh12w2PgbWWP0XjOHyRjVjaSfXbrHPtpGLm0dgeealr5NAcNMpeoVjZBrWnbcAXyT10De5EMIQqq
	CX2A3DuzGaZ7KT55ItBw+G54ix7qSxsnDe7RsrzvDmYlhPcWS+Vj6qV/glMG5vTM0LWlpTANzeA3v
	ypn2w6LHnWz10AuQyEmp4WpXCX8IfCoGaQZQ==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xeAWu-0000000AKKu-2cpb;
	Thu, 17 Dec 2026 20:24:17 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Thu, 17 Dec 2026 20:24:16 +0800
Date: Thu, 17 Dec 2026 20:24:16 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: vz@mleia.com, linux-crypto@vger.kernel.org, krzk@kernel.org,
	davem@davemloft.net, linux-samsung-soc@vger.kernel.org,
	stable@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] crypto: s5p-sss: init tasklets before requesting the
 IRQ
Message-ID: <ayPUcNMK7uzkDr_G@gondor.apana.org.au>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212-b175-v2-v2-1-fc367613427c@stu.pku.edu.cn>

On Sat, Dec 12, 2026 at 09:53:26PM +0800, Yuanfu Xie wrote:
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

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
