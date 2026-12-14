Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239281;
	b=b+RgXW5Q3cH90uqGomIpUi5LUO/PrlyixmkffUj2SauWBMbCXDry7mWDEKRNj8LVKs0c
	 8tkEcKPKN7e9IuNMR2/2AY04dq9MnxafNkJWgKSHosTxUShXvV55vQR5ZkM8woEMGlCuD
	 n7/L+ejpcgI6O1wlRZTZOXBeL5aC2iEZiMysIgiyuaacy7gaUG80a5UCMzUxuzvyw/Py+
	 0WH2WXQcdgYXdl6vD0yGM84yFQEAfS5F7EjgnygeM3qBjz/2niKVW4Hhup23SxRkfpL9B
	 OPst3b0xhg3Z7p12mh164FvknMjnN2xskLslnflMt6OdCzP/9KXRNO4JaKDoi3A5WeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239281;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=WsfGuLmdzVgAlH1nopmo9kAtgp+fH+Bn+pHTj0fhZ3k=;
	b=dIVoc7Hrqno1wJlC7ghjiaSLDLRsCezrHEpO3FzsFTre7Y81/7Q2idroYUQqUyPH8sce
	 y/Bmqro+9fA6Hz6j0k7SDaCzs2QIb0glFjCn9V5ub5w3fvM/cFbuhb9CWzWerm1Sj8zyf
	 4VcHo8t2SdFU7FVyx1c1X8ZMNTk4Z/7Q4xfM+uPFbXyE82vxOBk3JfxxOA5sgfwNR7Vni
	 5RkgIXQxQBRxmwpAZ46hwajZDXVHUpxNi/JK8B5ViUTvqH8+hzJQpnJpJSCbkvLh9Krpa
	 ZwEaMv5FXi1EDeMpiXfdbaT3CfuIaJFQ4IksMvGreJgaNJ3BG4MBRkiwEDyoydvX9lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KAbQyMDy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F226607042A;
	Mon, 14 Dec 2026 09:08:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KAbQyMDy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C48151F01807;
	Mon, 14 Dec 2026 09:08:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239281;
	bh=WsfGuLmdzVgAlH1nopmo9kAtgp+fH+Bn+pHTj0fhZ3k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KAbQyMDyx/2KnGi9hq6rkPC0V8hx9OwkFJeu/a6v549+LP5F+SuumTMYaHPQCCJ2R
	 DFmoPOwKiRXrhf1Noke2q8rYnP/Cc4MRowcajgPJkWG5TdsFF+aGHLy7z7482rlY0v
	 OVmOWx2QVylsuMy2XguAsVCVN7jEdGNtN1ve2Vk+u6f1XEGqP7578vtup4kGdsRd/P
	 9WYIqIEcwK42TdBlGl+Jl9+rlpl297h6f0dWOhMpxXFXOzsC5YZvwzhDxrUy8Q2KQ7
	 HKAvgVaywpp7k8rDmM4dtKh4VSedRk3CTBXEftad6IuQGfRghQHXq0qy6WlNSkii6a
	 TxenfnhkO3QvA==
Date: Mon, 14 Dec 2026 10:07:58 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: Herbert Xu <herbert@gondor.apana.org.au>, 
	"David S. Miller" <davem@davemloft.net>, Srujana Challa <schalla@marvell.com>, 
	linux-kernel@vger.kernel.org, Bharat Bhushan <bbhushan2@marvell.com>, 
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, linux-crypto@vger.kernel.org
Subject: Re: [PATCH] crypto: octeontx2: disable AF-PF mbox IRQ before destroy
Message-ID: <20261214-pastoral-muscular-lynx-f1d4fb@quoll>
References: <20261212093024.2753956-1-haojiang@stu.pku.edu.cn>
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
In-Reply-To: <20261212093024.2753956-1-haojiang@stu.pku.edu.cn>


On Sat, 12 Dec 2026 17:30:24 +0800, Hao Jiang wrote:
> otx2_cptpf_remove() destroys the AF-PF mailbox workqueue and mailbox
> while the AF-PF mailbox interrupt handler is still registered.
> otx2_cptpf_probe() requests otx2_cptpf_afpf_mbox_intr() with
> devm_request_irq(), so the handler stays registered until
> devres_release_all() runs after otx2_cptpf_remove() returns.  The remove
> path only disables the interrupt source in the RVU PF registers with
> cptpf_disable_afpf_mbox_intr(), then calls cptpf_afpf_mbox_destroy(),
> which destroys afpf_mbox_wq and frees the mailbox allocated by
> otx2_mbox_setup(); the IRQ itself is neither disabled nor synchronized
> before the mailbox is freed.  An MSI-X interrupt already pending at that
> point, or raised by the AF after the PF clears the status bit, is still
> delivered to the registered handler, which then reads mbox->dev[0] from
> the freed allocation and queues work on the destroyed workqueue.  The
> window is short and only opens when an interrupt arrives across the
> teardown, which is why this has gone unnoticed.
> 
> A KASAN report from Linux 7.4-rc6 (292ac9b693fa) is included below, and
> the same report reproduces on current mainline (07aa4b02beee) with the
> unmodified rvu_cptpf module.
> 
> Stop the interrupt after cptpf_disable_afpf_mbox_intr() and before
> cptpf_afpf_mbox_destroy(): read the AF-PF mailbox vector with
> pci_irq_vector(pdev, RVU_PF_INT_VEC_AFPF_MBOX), then disable_irq() on
> it.  The handler stays registered with devm_request_irq(), so
> devres_release_all() still releases it after remove() returns;
> disable_irq() keeps otx2_cptpf_afpf_mbox_intr() from being invoked while
> the mailbox is torn down and waits for a handler that is already
> running.  Once it returns the handler can no longer reach afpf_mbox or
> afpf_mbox_wq, and no explicit free_irq() is needed.  The vector is the
> one probe() registered with, and a successful probe guarantees that it
> was requested.
> 
> 
> Fixes: 83ffcf78627f ("crypto: octeontx2 - add mailbox communication with AF")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa) with CONFIG_KASAN=y,
> CONFIG_DEBUG_SHIRQ=y and CONFIG_DEBUG_OBJECTS=y, using a stub PCI device
> that models the RVU PF register window and the AF-PF mailbox window; only
> the test environment was modified and the rvu_cptpf module under test was
> unmodified. In the test environment only, the destroy window was widened
> with a kretprobe. Without the patch the report reproduces in 3/3 runs; with
> disable_irq() in place no report appears in 1/1 run, although the fake
> interrupt is still delivered 333 times inside the same removal window (the
> handler is not entered because the IRQ is disabled). A reproducer is
> available privately on request.
> 
> Frames marked [test_env] in the reports below are from the test helper
> module that models the missing hardware; they are not part of the driver
> under test.
> 
> [   44.787185] BUG: KASAN: slab-use-after-free in otx2_cptpf_afpf_mbox_intr+0x40/0x120 [rvu_cptpf]
> [   44.787216] Read of size 8 at addr ffff88800874bb80 by task reproducer/141
> [   44.787240] CPU: 1 UID: 0 PID: 141 Comm: reproducer Tainted: G           O        7.4.0-rc6 #2 PREEMPT(lazy)
> [   44.787275] Call Trace:
> [   44.787282]  <IRQ>
> [   44.787433]  otx2_cptpf_afpf_mbox_intr+0x40/0x120 [rvu_cptpf]
> [   44.787482]  __handle_irq_event_percpu+0x110/0x430
> [   44.787502]  handle_irq_event+0x54/0xc0
> [   44.787517]  handle_edge_irq+0x19c/0x360
> [   44.787549]  inject_iw_fn+0x62/0xd0 [test_env]
> [   44.787570]  irq_work_single+0x94/0x110
> ...
> [   44.788065] Allocated by task 73:
> [   44.788117]  otx2_mbox_setup+0x149/0x260 [rvu_mbox]
> [   44.788159]  otx2_mbox_init+0x2c/0x200 [rvu_mbox]
> [   44.788198]  otx2_cptpf_probe+0x307/0x920 [rvu_cptpf]
> ...
> [   44.788366] Freed by task 73:
> [   44.788427]  otx2_mbox_destroy+0x40/0x60 [rvu_mbox]
> [   44.788466]  otx2_cptpf_remove+0xd1/0x130 [rvu_cptpf]
> [   44.788488]  pci_device_remove+0x69/0xe0
> ...
> [   44.788639] The buggy address belongs to the object at ffff88800874bb80
> [   44.788639]  which belongs to the cache kmalloc-96 of size 96
> 
>  drivers/crypto/marvell/octeontx2/otx2_cptpf_main.c |    4 ++++
>  1 file changed, 4 insertions(+)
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




