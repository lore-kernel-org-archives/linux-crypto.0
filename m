Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740599;
	b=nG/2MNNHwg38zakjfzeQEyuyK/Yy0PqTeHhELU8LDgvJAzTqIoSBJ0ujJ6q4L1uLxcDh
	 bLvQpcBzGUzQ+h/xwGGpjEygJFuw2J+cfmqfnRw8g/0RKhFnhNBPy/P6kPhClh+tIALzm
	 k8HSIDqHrySSqUy2i4vKBlZ4H5kqWVrspevE254bwQDppFBZUM8mfPYzqJvXYaSAHw2v3
	 6+8KWfCnjtN9FKBPzbePWjkwVu6ldmIyycdNeqQ/M/sx9ABboL/B+ptbVJm8Sf5MtbtY0
	 lqC4FG1GYr9nhaM0ee7IR/+22nkK5GJcVbfGK1UUXfveSe22aNZLqCBL8zUkow1cxxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740599;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=h+Wg+6baREeExGoClVz2UTUcb5kRNq7td2EA6yChJWM=;
	b=COvY+gQab9Pf6aUJmyTAprk3I7WXvUfqZqjLp8e5caWwQHqSZoSOINv1HuBXxUX1oftk
	 /mEgSy544B0HyexBYKl5nkUvsmj4/KqMjGH3TbEABlL8qwAElayY8WTCTXx9Pr6oG5IDn
	 g1iaWaBkOavdP7EwJR/M1y9xFCkUdZYAxXMtOCtWyLhZl6eR2SusZGTi/cpOEqZdYEtX0
	 xUaFom5XS1+E6OsDm5YLTR4Ahn8UAhz20Wk6EuBjN+ogk5v7QsrmpAtp966eyvbDR6E82
	 Mk0iyCMROYKWvAii31bHFgGe2E7HEtWTseOxtVRIhDEKeeVcIaardpTuFJqtNfyCyxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QO6qNaUG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 323E0606A31D
	for <linux-crypto@vger.kernel.org>; Tue,  8 Dec 2026 14:36:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QO6qNaUG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68F921F0092B;
	Tue,  8 Dec 2026 14:36:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796740598;
	bh=h+Wg+6baREeExGoClVz2UTUcb5kRNq7td2EA6yChJWM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QO6qNaUGwtzTR4/lYFLmj+Sj8Gxo3RW1hsMfSaMGccmsXZDkSMOWiY9Z4vWY6MPmS
	 YhTodagTdncee48JhnsT+ViGoHSEVo4dZzFBkYuZ8N27HAHCUctqRLKk0yKtu32KBE
	 HJ9SvOo12aaPjIobyfg4uC87zwxX9ZemOWUItP0bAIca9dgKEwQuxiBqXrCPi4kkUf
	 Zp5DAkDAMNQtjTbVyjkcf1n+Ui0OeXc99mrwQY5EOvZBCtRTlDzeZNWqV5rCm8w/XQ
	 iB0sJjVZL6PQH4JE2gukYZAAqYIYm6XcwQKm62JYJv2TsjDwDafCMAy1FufW0bxVrV
	 kZxOM2ado1syA==
Message-ID: <sashiko-outbox-256763@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/6] crypto: engine - clear busy and recheck running
 in the retry pump loop
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chenghai Huang" <huangchenghai2@huawei.com>, herbert@gondor.apana.org.au, davem@davemloft.net
Cc: linux-crypto@vger.kernel.org, liulongfang@huawei.com, qianweili@huawei.com, wangzhou1@hisilicon.com, linwenkai6@hisilicon.com, jmhautbois@baylibre.com
In-Reply-To: <20261208141644.433987-2-huangchenghai2@huawei.com>
References: <20261208141644.433987-1-huangchenghai2@huawei.com>
 <20261208141644.433987-2-huangchenghai2@huawei.com>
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
Date: Tue, 08 Dec 2026 14:36:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] crypto: engine: inaccurate running-recheck claim in commit
  message
--

commit 6dc268f37981abec3519e05e1fed1f7133ef853c
Author: Chenghai Huang <huangchenghai2@huawei.com>

> crypto: engine - clear busy and recheck running in the retry pump loop
>
> The retry pump loop jumps back to the dequeue path directly, skipping
> the idle check that clears engine->busy and rechecks engine->running.
>
> When the loop drains the queue it exits with busy still set, and
> crypto_transfer_request() queues a pump only when the engine is not
> busy: if the loop ends with the inline error completion in req_err_1,
> which queues no pump, the next request is enqueued with nothing to run
> it and the engine queue stalls. crypto_engine_stop() also spins
> waiting for the stale busy flag, up to failing with -EBUSY, and the
> loop keeps submitting to hardware after stop was requested because it
> never rechecks running.
>
> Jump to the idle check instead: the loop now clears busy and exits
> when the queue is empty, and stops submitting once the engine is no
> longer running. Engines without retry support are unaffected.
>
> Fixes: 6a89f492f8e5 ("crypto: engine - support for parallel requests base=
d on retry mechanism")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chenghai Huang <huangchenghai2@huawei.com>
> Tested-by: Jean-Michel Hautbois <jmhautbois@baylibre.com>

[Severity: Low]
Is the commit message accurate about rechecking engine->running?

crypto_engine_stop() is the only place that clears engine->running, and
only after both the queue is empty and engine->busy is false.  Since
engine->busy stays true on every jump back to check_idle until the queue
drains, !engine->running cannot become true mid-loop to stop submitting.

Should the subject and body drop the engine->running claim and describe
only the stale engine->busy fix?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208141644.4339=
87-1-huangchenghai2@huawei.com?part=3D1
