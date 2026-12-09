Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837051;
	b=Nd+ZfyFtuGeLw4iJjmvK+XcqbMZp1MP+syYbANXC7dWgJudmS+lVryBTkqOsvWUlJgLd
	 grkl4yHg4r4xnQoXb93pRGRT0CJYiilrZCS1WzioBXQ79CUh0EdvCIoJ9HHjR36U9+G60
	 AfLF1oUysRBJhweJpkSq+tUgfLWpkKUGgcE95dEzsoeVxKvlYoo9lqsvNeHLFQINLtubg
	 0Tp/XOQMaE/tUaVOC1wUgSmn7sueoZpD9hIy7FkOiyjyrfm4z/GhhXqSVR06+Y84Mzu+J
	 gnplm0VMh/JOIx6fduoe/MLZXtr2Lm8KofjpfwCyCLN2sIYYPM83xjCkZJfj8lpMIQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837051;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NoMlQmMB+OYWksSmFH+2iuE/zl9NRDTBVSIIL7Qx13c=;
	b=cZxKshUZrH/Tmnuesqmj4Sa7RQpgwMTYNo11+8vxthRf3bAXeyiNTN2kNKTtvpfZiomb
	 Gfews4vs62dpxCWGNIHdpKC82dAwPNK1l7CxykgpOpqc5SMDWCuM9ZA6VO/OeD1HbZAVB
	 q7LUDonStfcKbWEiUSufejvD2GcvmJORGK8hbrGjWWdgnPkxocVDOdIQYPmqrah77UO7p
	 cK74MtZ3HCyT967YcMFhj9jpYKiGMz3+tJzQHXFe1g1H2uO+KH6weNx71IWVZIOXBBFCJ
	 yCpW7+NrnfoWfVblH0gzz552/FgJVoxtUfp4v0lj00tBCUOznM71kaQDCmO96QMSVkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b9LEFgkW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01CFB606A335
	for <linux-crypto@vger.kernel.org>; Wed,  9 Dec 2026 17:24:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b9LEFgkW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 661F91F0092B;
	Wed,  9 Dec 2026 17:24:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796837050;
	bh=NoMlQmMB+OYWksSmFH+2iuE/zl9NRDTBVSIIL7Qx13c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b9LEFgkWvsTseTFRfzslPAhjMNF0pTdb3pXPp964SgaCsgQ3UOzLtyVCDCUcbWzD6
	 yUO3t6mgljjcKAK5cp0ym/sx+U9Wuz2iXLsFL2ye36J9E3HNZiWprpz8/tyP/9dr1U
	 d5p/jo8YfuEVHrsESId2ODKLWD7sP9SKlq5WZSmIIDnYpzdI1SlmV2C6Bj19sDZt93
	 XWnRldKsfweZ7uANUIUqk9vg/9aeON5IphjbLeinlTmUWc+sOulMKxgUJl7cjOzPTs
	 VUmgUoNHD7k3nk/M/4z2hX0obwnk83Q5851SFBg2pwk+73RPmUvHR4Yy6opNOlLDOb
	 HjdbRGDuM4xrQ==
Message-ID: <sashiko-outbox-259268@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] crypto: engine - do not wake the pump only to go
 idle
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jean-Michel Hautbois" <jmhautbois@baylibre.com>, "Herbert Xu" <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>, "Iuliana Prodan" <iuliana.prodan@nxp.com>, "Chenghai
 Huang" <huangchenghai2@huawei.com>, linux-crypto@vger.kernel.org
In-Reply-To: <20261209165444.627291-6-jmhautbois@baylibre.com>
References: <20261209165444.627291-4-jmhautbois@baylibre.com>
 <20261209165444.627291-6-jmhautbois@baylibre.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 17:24:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] crypto: redundant queue_lock acquisition in
  crypto_finalize_request()
--

commit 7ea4fafcbc5b81e1b5e092fb623f6a8c0f5140f5
Author: Jean-Michel Hautbois <jmhautbois@baylibre.com>

crypto: engine - do not wake the pump only to go idle

For engines without retry support, this commit clears engine->busy directly
in crypto_finalize_request() when no request is queued or in flight,
avoiding a kthread_queue_work() wakeup of pump_requests just to go idle.

> diff --git a/crypto/crypto_engine.c b/crypto/crypto_engine.c
> index c644e20ef04cc..6b439c3e7c919 100644
> --- a/crypto/crypto_engine.c
> +++ b/crypto/crypto_engine.c

[ ... ]

> @@ -55,7 +56,17 @@ static void crypto_finalize_request(struct crypto_engi=
ne *engine,
>  	lockdep_assert_in_softirq();
>  	crypto_request_complete(req, err);
> =20
> -	kthread_queue_work(engine->kworker, &engine->pump_requests);
> +	if (!engine->retry_support) {
> +		spin_lock_irqsave(&engine->queue_lock, flags);
> +		/* Nothing to start: go idle here instead of waking the pump for it */
> +		idle =3D !engine->cur_req && !crypto_queue_len(&engine->queue);
> +		if (idle)
> +			engine->busy =3D false;
> +		spin_unlock_irqrestore(&engine->queue_lock, flags);
> +	}
> +
> +	if (!idle)
> +		kthread_queue_work(engine->kworker, &engine->pump_requests);
>  }

[Severity: Medium]
Can clearing engine->cur_req be folded into this post-completion
engine->queue_lock section to avoid a second spin_lock_irqsave() on every
non-retry completion?

Under queued workloads where crypto_queue_len(&engine->queue) is non-zero,
idle is false and kthread_queue_work() still runs, so this regression adds
extra lock contention against crypto_transfer_request() with no wakeup
savings.

Both crypto_transfer_request() and crypto_engine_stop() check engine->busy
rather than engine->cur_req, and crypto_pump_requests() returns immediately
while engine->cur_req is set, so engine->cur_req does not need to be cleared
before crypto_request_complete().

Also, waking the pump whenever !idle still queues pump_requests if a
concurrent pump run set engine->cur_req during crypto_request_complete()
while the queue is empty.  Clearing engine->cur_req here and only waking the
pump when !engine->cur_req && crypto_queue_len(&engine->queue) avoids both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209165444.6272=
91-4-jmhautbois@baylibre.com?part=3D2
