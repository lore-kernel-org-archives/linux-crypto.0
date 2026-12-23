Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797993434;
	b=xSNUXidVHa5py6j2adIwQliSKqZjWVC0af/uvU2xT4cQgFr3VRYZw1xappWGZJQBEixo
	 qDrjpAMxfuVpQiXMiv1dUL9VUuv0ou0sRhWIg+3FJLCvGYabT7ucL07kvOuWUL+RIRyYT
	 t07mgsLiJtl9HT7cEQGfKxqRb6FJepqRHAfavEgnPiX1kId4yNOPzmJ5xveODjQWXKLlE
	 Yvqp2zS2bL3SqieWBpQLSZqZKQAhvshLuABtoyRqavUvsKzLrE5FgEg8OuQH+wOhRfIED
	 5Ol9PMYdnf1Re8g5vr/8eW3U0hvsmoTbeyvPIC4W1Xt/PZOx96qQ355IPBvr8qNti5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797993434;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jdF10ElwS86y9+rmEygISCjsf014uOWdsxnPmIBPrrM=;
	b=ZJMfPrBPMJAPLGyMsZOf7o3kWipnO+MzgYw82BXm7ocrFzswFBHv9tBjAmgkKkTa5wA7
	 visQ//X7HezEvZEE2Hn1wU54qpdTA78FwngLtaHMI4OMXMasKNgunVI9Gl9Ltg2ux78QB
	 qsn0Twvl5JyNpfsprtzXtYc4WJj/UFmZ6rq7InwLUCiRnZbW7Jy02wZXighdwitFwWRyl
	 pca4P7zJe3cB9+sY9KZ1QrrKeIgUuOxS6T0ESzdDdpcU+xTZEWTyIIC8KSxBSqbk4p7LC
	 oakl9wfGFiiUQVe7gXOUSu/jIvI7R1T/n7BCKBTGPvsC3puWfcDOucCLf9omtqTSpug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gLXmrZrc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08EB1606A31A;
	Wed, 23 Dec 2026 02:37:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gLXmrZrc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BD941F000D9;
	Wed, 23 Dec 2026 02:37:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797993433;
	bh=jdF10ElwS86y9+rmEygISCjsf014uOWdsxnPmIBPrrM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gLXmrZrc34umM9IjZ/bbupMiQoIg+VUjfD8A5m2vIre12jpZkf8BoOG2n66kR7XQH
	 yl38E6r/eFZK5WdACGEhgM8QlWllsDa7o5FGPMQFY3sxUL/A7DJ/eIkifTjMQMXFJ1
	 t5kc3nkhNlmtHckniSyD44+YCJ6hqFkz/BuF80espqdTCTWWMyDR4RRsiYcmeuShmx
	 updoYCzcAThJ80Ki1/dc4RyfLUPc8C6VMSCRPituJbkuu5Nj459l/cURqe0gKNUdbT
	 2Z5NDz+v9dnc/YYZTSzPwON8hsA43+e/p5Y8LjqSiW/+5+GMoMfLI41CA+4DLWLnYS
	 PuMWC1Wu2B+qA==
Date: Tue, 22 Dec 2026 18:37:11 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Lukas Beckmann <lbckmnn@mailbox.org>
Cc: "Jason A. Donenfeld" <Jason@zx2c4.com>,
	Ard Biesheuvel <ardb@kernel.org>, linux-crypto@vger.kernel.org,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	linux-rt-devel@lists.linux.dev, x86@kernel.org
Subject: Re: [PATCH] lib/crypto: x86/sm3: Limit FPU sections to 4 KiB
Message-ID: <20261223023711.GA5662@sol>
References: <20261219-x86-sm3-fpu-chunking-v1-1-7d2a453da4d0@mailbox.org>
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
In-Reply-To: <20261219-x86-sm3-fpu-chunking-v1-1-7d2a453da4d0@mailbox.org>

On Sat, Dec 19, 2026 at 07:11:57PM +0100, Lukas Beckmann wrote:
> On x86 the SM3 functions run in a single FPU critical section
> regardless of the input size. Since FPU critical sections disable
> preemption, large inputs can lead to high scheduling latency.
> 
> Process the data in chunks of at most 4KiB and allow preemption in
> between chunks as it is already done for other x86 functions using FPU.
> 
> A single non-preemptible section stays under 20 us (the target suggested
> in [1]) as long as throughput is at least ~205 MB/s.
> 
> [1] https://lore.kernel.org/all/CAMj1kXGRNCEkTFPGM03h1N+HtOiLVMcm89UJYMZcuWjyFAp5Ag@mail.gmail.com/
> 
> Signed-off-by: Lukas Beckmann <lbckmnn@mailbox.org>

Applied to libcrypto-fixes.

- Eric
