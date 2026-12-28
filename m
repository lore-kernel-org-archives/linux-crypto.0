Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798483255;
	b=m+tf8sKEvHx2G0qtdYEc2qN05RJzh97gU+Z0Mg4L9hlEP8nIxlaL0KUM9JTTmdQJMibr
	 a++krFYQgog11Dm5T54xL6LFgXGX8Bcva3TlAMDsS8QAyMjZ49nhA294mQn4pMqL2KMEd
	 LyQ9ijWYwBISd3BFhBKvrUERIRIucqFLRDwBB44wkdXUvyhvCpP5Rm98lxpcZ0AT2g42d
	 OPWpzp+BmtoMMhOA3qzWO9+GSTq1rmKe8Tuie3XFcFrnyN6MzXLHAFf6TwPloxDej5uE9
	 voQewmGHWww8tiPZY99TUvNZo6yufRAB3zAxfFFuSaXA6OmvQCwcvoFOamIFlGquMbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798483255;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=a9ySXWtc9Y394amu4fLO2viZ0P27b+kUXIkOChU3SOI=;
	b=WBTdw4BZGA64yvQ4LvpPSP2lH3cyhCe+IHjLTPLI1dW8VTbnPIosr7cAYnQI5a53WqA8
	 hyWbka9s9Xvk5Pkf3LXUr/hV4TKslagn+g+pl+HL3GmAy9BbsUoCvMoLLMRGU8O41c2xi
	 7iGVlCoEIVq78gui+IYZOU+eEy5v+NGsdzu+hXfSrMxblmrEAJenumSkGPD2NXv+g+ice
	 hV+xoWtfUd1s3qVKVTOWMOuGNZwXMbPta5w+HlX65nAYZM/NVASxmXTJ3w1NdE0FZTv0R
	 v8LRUrX7HQJOIJw6IE7jTviVlQbOKS7WZ6cprJPTq8p8bR2S8hMHxK1IS3STPTVfhMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FwhEsSRj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 995DB606A31F;
	Mon, 28 Dec 2026 18:40:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FwhEsSRj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3F661F000D9;
	Mon, 28 Dec 2026 18:40:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798483255;
	bh=a9ySXWtc9Y394amu4fLO2viZ0P27b+kUXIkOChU3SOI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FwhEsSRjuckcuaieP6ieownIN+pJ+r3IvY+hyCvzlDXnwroTIBrGYYjGfLNsLYKae
	 8SFCiQxBEW9/wQ7qFUr3mYyn2D7SPztU/JuWNMxEfwdJSQqUNcUGwhyRnB1BvO30rC
	 iXRap+5lttP8ezaGq4KMJtIEvRjQIgF/LFtDxtJH+4azbo8HaiCTfCroa7i2je8k5n
	 1fkTo8S/JCpivP1A9rFlFGjd3iPVUaJhCfxq+Dm5OGitduQrAeo0zbhGA7dwT2d3d3
	 OY9HpursJIfRgqcgiXUtVu6DWIsC36Z1Sa4OQu6/K/fKyilDC9Uv9zfSMreZ6EUD6R
	 yJVgiI1JvPidw==
Date: Mon, 28 Dec 2026 10:40:53 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
Cc: linux-crypto@vger.kernel.org, Jason@zx2c4.com, ardb@kernel.org,
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu,
	alex@ghiti.fr, tytso@mit.edu, herbert@gondor.apana.org.au,
	yuanzhu@bytedance.com, cuiyunhui@bytedance.com, davem@davemloft.net
Subject: Re: [RFC PATCH 2/5] lib/crypto: riscv/chacha: Use Zbb for
 single-block ChaCha20
Message-ID: <20261228184053.GG2550@sol>
References: <20261228085016.2822-7-zhangzhanpeng.jasper@bytedance.com>
 <20261228085016.2822-9-zhangzhanpeng.jasper@bytedance.com>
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
In-Reply-To: <20261228085016.2822-9-zhangzhanpeng.jasper@bytedance.com>

On Mon, Dec 28, 2026 at 04:50:19PM +0800, Zhanpeng Zhang wrote:
> The kernel RNG calls chacha20_block() directly.  It bypasses the
> stream cipher implementation and needs the block function built in
> even when CRYPTO_LIB_CHACHA is disabled or built as a module.
> 
> Add CRYPTO_LIB_RISCV_ZBB as a hidden build condition independent of
> the stream cipher.  Enable it on RV64 when RISCV_ISA_ZBB and
> TOOLCHAIN_HAS_ZBB are set and KMSAN is disabled.
> 
> Compile the existing block code a second time with Zbb and a fixed
> count of 20 rounds so the compiler can use roriw.  Exclude this
> object from LTO and keep the dispatcher in the generic object.
> Use the generic path until alternatives enable both Zbb and Zkt.
> 
> Add a KUnit test that compares the output and final state with
> chacha_block_generic(), including counter wrap.  Offset the output
> by one byte from a four-byte boundary to exercise unaligned stores.
> 
> Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>

None of the other architecture-optimized ChaCha20 code is wired up to
this function, so this feels out of place.

- Eric
