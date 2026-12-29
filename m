Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798538003;
	b=r5+AafgzT5fbNJOlFLewfvyEMIA/VjmF3VgnQCObvDewuz2bsLcJqwbzIh/yJt1+fGAb
	 msj/akYjNNEWLzqIsNZnZ4OiIzAcjABw8jEFR9WIcRBV6xkFiIxe11x2obZVB0dplS73z
	 XZh+kjR57fqbpqh1eardQdvNH0gZECgWd/NruyeeizslFe6U8dDB4F2YVqjBaPBGfWnrj
	 TBMqW/3doEjo2rR5dNFxGQeQg+SfM+eM+Vrb5zmJ6cSj2lY4FbI4ta8vybzYIIHhB3FLT
	 RxYMlxAzJwAPXjc5SpyCkX92XjIT2XBTvuYPxXqxWDaMSQ8lLi4uFvGnWYbSIMTX7Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798538003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mGn20qjFu9jnym2MGuQ/uBxvyHbMZ9pWrDQ94aN+KbY=;
	b=Y6gMbC8P7WLGJGp1WkQY04zNMx58oGDczdmO0/2GujhC8rjqQ/XiL9LgVlsnYBPDeVIM
	 lLsuR3nqz9ieBsXkM4X3W809KFdEKHKbIlCo1nX+sqNQug/4ydVQvQBXwCXmk/NHu2rPS
	 2EjFzkwAyO1wYOAx+G2EXWat0aMU6WJ19WcN32MXmeXQMUuji+5a+WKGcHQNczdzKCaXB
	 b46RKXUSNZU0tnbr9/1iguP5oQbA6WuBlIWqsJkGW8km6BL2Prmb6iv9V/a55h73HvkpK
	 /gDVNd9miRqoo8H7QK+XdvjzDn1oomY2WRMrqHu0nyCoRlWaEuiRnq5PYEP0pDaC6WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=skGsV2xV;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0F85606A682
	for <linux-crypto@vger.kernel.org>; Tue, 29 Dec 2026 09:53:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0F85606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=skGsV2xV
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so2978288b3a.3
        for <linux-crypto@vger.kernel.org>; Tue, 29 Dec 2026 01:53:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798538002; x=1799142802; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mGn20qjFu9jnym2MGuQ/uBxvyHbMZ9pWrDQ94aN+KbY=;
        b=skGsV2xV/n16dI8M9BCrG8lZnpC0EQ9PRoBLTFJDMRNEVuIEtRPj8j6C+zwFTuviJn
         G0Me7BkwarjuLaR2f6MwaOayVW0MOG/v2eszFSfcnqfCgSATNrhVcmd3V0hf+p8fNx4e
         tKKu+zdqW6nAA7bDukOUndSq0Rb28EQSW4jn9IibT08l2OZVrNTG+d/96Mla8isMG35O
         vQ89SijcrKuY5TArfb6K0VH8E5bULYa4yLxtywcEJb7AgDXh3aCmtTjzAtY8XYx4kbk0
         Se+oixR5P8jv//X9aLrVuWji8uA8wAo4mUbVBnGej4QeMkHh1Hnjjm8DP+2LFLKFgHaA
         cShA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798538002; x=1799142802;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mGn20qjFu9jnym2MGuQ/uBxvyHbMZ9pWrDQ94aN+KbY=;
        b=P75MVmeLokD9wPPvv6qB7k290T/4kllTIs/GjbJFM76WZpgUxa1uYdL0DOglXWzGAr
         Ux7vVQ8CQG+wo4jPNTev8qo3dYshQg8c3lbufymGEHeM+AnWEmyYot72gGT+OdsF7GoF
         eZF2NbmJhMBKFNi37jy2Gy1eXX6qvMefcml4hc7IjaVTk2Mjyo3BNe0x6AddhVzl3xba
         PLUk8ESzZiAkl32Sl3J5PNsWdKftl0KZZwdc/9Gs9gWRD1zft9A/gKSqxhi0Z5BbqStB
         ucT0trASw0c5ZXrgsQWjgURlxXCkhZl9EVZMGlHyag+Nx6vrdLyWcatYXnptBFqHvvZO
         ep+A==
X-Forwarded-Encrypted: i=1; AL+hErFex2F7ztmy3Sw3kBjP5wSR9Ohrk29mt+xiFsv0dYM7nzTfHWRqGkdpjCtYafQ2uYKq7wOqinoqCuARLZI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHboalrVoiSNODKwypya2GfeeCbBnqiJlz2OM1xOvnMnypsqq8/
	pOHel/8++iKI45OOhCg35YRt3fXhcHwb9HgpTx1MIPbIY0RohqKU61jVOcvqKmR24gI=
X-Gm-Gg: AZFdTZesixTTjnSTY9uBC6a8pqLM5nL34CutTGXFZ6PIPMzMm/CHBGa9P4tZSIT/GRJ
	0bgfEDBtSaMJRjcOkCIFq32/FbxJ8c7+d/llDSp3ccI0SR5Ynnky9Y5IjMsTEJP8Lht4+sGHF6o
	p9ffhkKsQW/IpddaIwoEKxnUlC76Lii7JF49Mg4P/2NnO5c3h4PP+pckX4+XbVN/xoeMPL61t7O
	x5K172WpeKEijWXoTnj4lZXcbo7KT+iS8hTR2GAmQnPWLeXJ+INM8zoYGkfpz+VwwM7Bl1HuAj5
	l1Y7R3akYiUn2pmEqn4xdJNOg8AYtXh3DyZvzzilJsyCxlbuTvBhMQVuXf27K2Zlb72q67fcCCi
	Cxk0R7hjeddetAgcyPV7jE6ycPzG0vGzBLZjOvWcgmzv2+Pnf/O29W1uF35RoFYi/JrJJBrzgnF
	w8FVz7xv0vnxaibWl5y11WJDrgq6ghX0CoW0pNa+ymbAhE6EGt/lVLRwwnFVCPJ8o7Gxp0+E98u
	KSiqm5Xd5G9lVgODcBMM90VeEikisnIjxSiyZh/yNVHdmg3jiusWveJvaxifCGHg+kakjevXL5N
	l6sKHeF9K6LRFC25HMGhGmmtHYPPZSqm04X8Mh9jyO+sbLdRRuUL9VglyWLqlDr6
X-Received: by 2002:a17:90b:4f91:b0:3bc:7687:e45a with SMTP id 98e67ed59e1d1-3bc7687e819mr5450972a91.18.1798538001939;
        Tue, 29 Dec 2026 01:53:21 -0800 (PST)
Received: from dell (n220246052102.netvigator.com. [220.246.52.102])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c41db686sm50258153a91.10.2026.12.29.01.53.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:53:21 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Antoine Tenart <atenart@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org
Subject: Re: [PATCH] crypto: safexcel - disable ring IRQs before destroying workqueues
Date: Tue, 29 Dec 2026 17:53:17 +0800
Message-ID: <20261229095317.2922962-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-291164@kernel.org>
References: <20261229044835.2617900-1-0xbeac@gmail.com> <sashiko-outbox-291164@kernel.org>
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

On Tue, Dec 29, 2026 at 04:59:12AM +0000, sashiko-bot@kernel.org wrote:
> - [High] crypto: safexcel: single-loop teardown leaves cross-ring
>   workqueue UAF
> - [High] crypto: safexcel: ring reset before quiescing allows DMA to
>   address 0

Both points are valid:

1. safexcel_handle_inv_result() selects a ring across all rings via
   safexcel_select_ring() and queues onto that ring's workqueue, so a
   single-loop teardown still allows a higher-indexed ring's IRQ thread
   to queue onto an already-destroyed workqueue.

2. Calling safexcel_hw_reset_rings() before draining/cancelling the ring
   workqueues zeroes CDR/RDR ring base addresses while DFE/DSE threads
   are still enabled, so a running or drained safexcel_dequeue_work()
   can trigger DMA to address 0.

I will send a v2 that:
- splits ring teardown into a shared two-loop helper (disable all ring
  IRQs and clear affinity hints first, then cancel_work_sync() and
  destroy all ring workqueues), and
- calls safexcel_hw_reset_rings() (also disabling DFE/DSE threads and
  ring AIC interrupts) only after all ring workqueues are gone, before
  disabling clocks.

Thanks,
Yuansheng
