Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798482885;
	b=UyU03rDG9y85KZDJogSW12sxnsHwl+lNkxQBNS7yZBlelun8Pe/fui29ohkW+AuQxDEw
	 BfWi9xhNPQK7Bg9m+3+hjivOvmjNSxNQRw+Gz4b46Ly2zvx3AVIyLSq/3T2w54dSyBTGP
	 vtkLe3xmUQNzkNO8SVcDUPCy/V7U+kUZEtyJQBg50pE6bSb5aIBDHKaBAP9SZWQW4FnRA
	 xKYrqOFDEX90b/8s+i50UOdi/S7iBhk+BTKI4lf6DpExqzfhqehfGnZY6wMuNUzYyyDIG
	 lCDd55VuiPtjDpdKef3BL0q4SK++YaP1Jblvv1Tax080A5DjL+9upoTd4GVsXeJVmdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798482885;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lFG+R3YAWfUHpooyu5iTygTfewMb96VCtqhz5hIEoNk=;
	b=GovpVV+uI3o80eT2cL99VP48LbFM0UXZDfaP3DPauVe1xYK4LIn9MGzPMCcKD8Z+E+5A
	 DbDv5s7pzX93jYpFPmh+mLC9nKDvO5hPbVFMcPlY8qN2NYF5JcWPfMbVeDV8zM6Neg0io
	 i/+SpeDbXAAQBWBWimAjGE0/IxivjhdcBhine94/8ouDx6Cq54sH7e1trXawnwtRfTade
	 LC/qZ/lJWrnmQ4FSR+qUt0hqyjA3/DhTxgUa6YEov2yGKNKuHO79YSKLs7ERlQ0vzCytP
	 oVrHXxBbEJ2iu5nwPhXbBwsjlASORDpu3JcvALIrMqnxu5WKfarpgUZZrAM5v3geuuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O+ZRRiKJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DFA1606A683;
	Mon, 28 Dec 2026 18:34:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O+ZRRiKJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C3D01F008B3;
	Mon, 28 Dec 2026 18:34:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798482884;
	bh=lFG+R3YAWfUHpooyu5iTygTfewMb96VCtqhz5hIEoNk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=O+ZRRiKJ1bgudBwkBwV8OF8Y32xW7SJ4k7b3SGsGYBFxUdM0kiNGIdvOM1u6cNhce
	 K5BxsIBYpTna8b0jWpdSfW6kiZTfD3oIBzOcPy/JTlyAyk32vX55RB1TYU5vO1If1b
	 zy27ewoc7oHnua3vq6JpqcmAbQChIalV8l4gQLCfMkxxdaN+FksRAWISLGdTaWGDuK
	 OhhqnNjXwKf2U9yFZ8ymnRXzFY5kc8QMSm1I8T79pD9yF4zw1SMfuwu0HTcsATWHHI
	 2Mvz00XNH1Tqva4Z+Qv0LvWetc1nW7awmmda3ijvODzDi8ZmNPIcVW8lDgvh6ds7jG
	 fYXXtivxjEcMw==
Date: Mon, 28 Dec 2026 10:34:43 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
Cc: linux-crypto@vger.kernel.org, Jason@zx2c4.com, ardb@kernel.org,
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu,
	alex@ghiti.fr, tytso@mit.edu, herbert@gondor.apana.org.au,
	yuanzhu@bytedance.com, cuiyunhui@bytedance.com, davem@davemloft.net
Subject: Re: [RFC PATCH 0/5] riscv: Use Zbb and carry-less multiply in scalar
 crypto paths
Message-ID: <20261228183443.GF2550@sol>
References: <20261228085016.2822-7-zhangzhanpeng.jasper@bytedance.com>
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
In-Reply-To: <20261228085016.2822-7-zhangzhanpeng.jasper@bytedance.com>

On Mon, Dec 28, 2026 at 04:50:17PM +0800, Zhanpeng Zhang wrote:
> Motivation
> ----------
> 
> RV64 CPUs can support the vector extension without providing the
> vector crypto instructions for GHASH or SHA-256. RVA23, for example,
> requires V but leaves those instructions optional.

Yes, and that's a bug in RVA23.  Vector crypto needs to be required.
The RISC-V people need to get their act together and stop the pointless
fragmentation into two completely different cryptography extensions.

- Eric
