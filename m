Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795949315;
	b=I5YZyDWWsl703L2Ljl/m7PnNi5PC2ORp6z44+Kl8lEcXXWba3CI0wxOHAHJE2B6koEYm
	 9nO+N7z8mjUrXQlWigmAOD/mZQEI+uxMUo4dPjwFttREHhjo/Vv/t2CJAfCmOte1Ltqhg
	 EgOVt92e7PqHyT9rDaLX7WdcJkZaB8zdSB+gylm9X67aZhcUnFZzhcFUhpggFP+0kpw6e
	 rGD1ronKxtwOcyRn/ysS9vTG+/iM3ygBOciwGdTC6bbClG/SsZBWvPBgHKV1ZVENVnBoz
	 8KpBO4DlT0+x+mqNKPn4fqs2sYKqxiZ/cNkcZzLRzOEog3v7OO8oj/0t+KLx1rtuYAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795949315;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6qUH+Qa5DkJEgSdnsqzsubrbCTHOP6prfBCIvGc6Cdg=;
	b=dzRMT57ozG1XjNVhr4rbxrrld9RPwx9O1mqgnxLi4YEHwvzM46Z+uThuhuKmFUuGDFh2
	 TEDMVbdVNgd0tAb5KEiubH+DZUee+tHRIyIeGFarSAq8Dqox3d/o3oCve0AeBVvxIkczp
	 eainJmIvdcQjl5O+eU31naKb/nZvcQlSSqRWbGrlc43AgfyNU82DT55xYNqlKqmZXieCz
	 C1yS1Rtvpy25dnXjBmHoZAu96LZ1SupDa6A7ok3HyrPIK6ARzjiateA325xLXEioNrq3b
	 HLo+EpaU5E6MF38MA5WFJenK0jIEd1x5BtfH1Z8F4rnmfyvCI9r+yeft+b5ikTf/fzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LY7H7P2x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 342A3606A323;
	Sun, 29 Nov 2026 10:48:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LY7H7P2x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 086D81F000C1;
	Sun, 29 Nov 2026 10:48:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795949314;
	bh=6qUH+Qa5DkJEgSdnsqzsubrbCTHOP6prfBCIvGc6Cdg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LY7H7P2x/KzOKURjnaLWzg2OkQoOx32HUP9+gvgATxHeGQ86EVm1ug6qiN+tSLNxR
	 m92+VERyRFyDNm2LRsNsIld2dfoyqZdM/SYLd5lcTsxO1oWQ5I+j+ybycjunI17nNA
	 d/DnIof1ll2uZiPBdTWG2nFRLzN87rhxklnzAigKeBUuk2TcdV6yKswGvcc+sB7Jum
	 IgOQXK4rJhScB+sBCGApSSGqjPm6Sbq6xL8mDLfD5Iuf6DMp8HZPCHo6Ds/jHJADVx
	 eY7S24CGMqlmJX8AeaeGT6Q87IK6MF6q0GYdjuLLL39PXLX54msnouXRC1T/oGObCH
	 gD9IG+JAtVWvQ==
Date: Sun, 29 Nov 2026 11:48:31 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jose Nieto <jnieto.alaber@gmail.com>
Cc: Corentin Labbe <clabbe@baylibre.com>, 
	Herbert Xu <herbert@gondor.apana.org.au>, linux-crypto@vger.kernel.org, linux-amlogic@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	Neil Armstrong <neil.armstrong@linaro.org>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH v14 00/30] crypto: amlogic: add support for G12/AXG/A1/S4
 and misc fixes
Message-ID: <20261129-wapiti-of-mysterious-snow-52050c@quoll>
References: <20261126193241.1471372-1-jnieto.alaber@gmail.com>
 <20261127120103.1532882-1-jnieto.alaber@gmail.com>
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
In-Reply-To: <20261127120103.1532882-1-jnieto.alaber@gmail.com>

On Fri, Nov 27, 2026 at 01:00:33PM +0100, Jose Nieto wrote:
> This is v14 of the Amlogic crypto driver series originally posted by
> Alexey Romanov.  It rebases the series onto linux-next (next-20261123) and
> adds, on top of the original patches, the fixes required for the current
> tree and a few corrections raised during review.
> 
> The original 22 patches by Alexey Romanov are kept untouched (authorship
> and Signed-off-by preserved).  On top of them:
> 
>   - the fixes that landed in the driver since v12 are preserved (IRQ
>     handler return value and fallthrough, devm clock management, DMA SG
>     unmap on the cipher error path, probe cleanup, devm_kmalloc_obj
>     conversion);
>   - three patches add what is needed for the current code (drop
>     CRYPTO_ALG_ALLOCATES_MEMORY so dm-crypt can select the hardware engine,
>     the ahash ->digest one-shot path, and a small cleanup);
>   - five patches fix issues found in review: probe/registration error
>     paths, key/IV and SHA setup descriptor lengths (plus a duplicated CBC
>     IV copy), the redundant A1 platform data, the A1/S4 crypto clock, and
>     the binding property order.
> 

I see here two versions clamped.

Do not attach (thread) your patchsets to some other threads (unrelated
or older versions). This buries them deep in the mailbox and might
interfere with applying entire sets. See also:
https://elixir.bootlin.com/linux/v6.16-rc2/source/Documentation/process/submitting-patches.rst#L830

Best regards,
Krzysztof

