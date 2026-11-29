Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795949203;
	b=baARWLCWuiRZUV5Oe1dJrv1DeFeFRgCpvDsnTTDAR7A9kNmxeejFPFH94toZR9nSIMMM
	 VJn+Rk4MN1GN8otrElpiIr6xWYlGBxXAq+ZnpQFiIB/YflK3fnEJu/MTbng24/IB+hYhN
	 uiPwIDHPzHv6TqO7n/Lsfr9Zpfz8VL5U22sBkSUx/glG5B+S8jm2IyYrze/MIF7oSWdCe
	 C/1DMYzGsASibyy6vIHspNXhQMiyoXVaEqlklAbRr8syQc1O/2hMbU8MZzMFengnWf7aM
	 hnwNFzRfvOU5Nv+13A1IRYnrPSHIC2YcNkAi3wJpGYtEmZci92rrp2rj8KT767HT1Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795949203;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=QPxhVY6nFXc0620R+FXDlq2M+AZieJtjLk9aptEqXi4=;
	b=K/mxc+XFBZ9L4lj5VmHPWfgYJV7irj3Hv/8hLIWbPh3GPcqd+v/3YEKrwLCXkncjFUDG
	 1l+NJMXF6IXaz0Sd/QWEuLPpLRJv8Km4gWGCoIv+0KmkOHqr8yab6ndvi/mUPobrB7NBt
	 HL3Ns1vovGjY5PStGNaF/jnhAsDez5vlLRG+YIo464RWje8j7csHg2lVmEXYFyUeUe4So
	 A2yEmfvZPl3aJup+8gmDW+Vthk8v3Sf1hn7vyBrfxOlodsZPAmFpt2hUg2StraNpJFJqi
	 AHkjWenQP8hwOpKo9+bVMvl+BOAy34geNJdj19L1XsuMdGYtcHH8TCWzqhO6tMlOi1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GA2mtDX7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD587606A31C;
	Sun, 29 Nov 2026 10:46:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GA2mtDX7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FD131F000C1;
	Sun, 29 Nov 2026 10:46:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795949203;
	bh=QPxhVY6nFXc0620R+FXDlq2M+AZieJtjLk9aptEqXi4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GA2mtDX74rInWeRQndspGhpaciralADbidb/qLAT4LaqQymSrFx462fkb6ETHZ79i
	 ox0ThMdXDshuZvMj6sN5wtIHrWqTMBbfYQMehbI8rru9NKFgUv/B/tWm4vw0Y0icG8
	 jYjgfGvWhXlMkVGJ5Zilw/9JOb7TGZh7cfBmLiEEL45sNWfZWRJqgGZNl6ASMkuyJm
	 iNYFzUSxxMFSAad+GhNmkR1aeXNz2/O44ei4vtTI8YJGAWcNvEqjRT++wHoNlv5x8G
	 /5/X6ycLCFPPjeVptaY6H+rgMmy0xd8hqjtdqGoFyhGxHOYkAPtXb4L688fiqa8j+M
	 fZ5x2wIfhCLxg==
Date: Sun, 29 Nov 2026 11:46:39 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jose Nieto <jnieto.alaber@gmail.com>
Cc: Corentin Labbe <clabbe@baylibre.com>, 
	Herbert Xu <herbert@gondor.apana.org.au>, linux-crypto@vger.kernel.org, linux-amlogic@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	Neil Armstrong <neil.armstrong@linaro.org>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Alexey Romanov <romanov.alexey2000@gmail.com>
Subject: Re: [PATCH v14 02/30] dt-bindings: crypto: amlogic,gxl-crypto:
 support new SoC's
Message-ID: <20261129-tremendous-versed-waxbill-bccaa4@quoll>
References: <20261126193241.1471372-1-jnieto.alaber@gmail.com>
 <20261127120103.1532882-1-jnieto.alaber@gmail.com>
 <20261127120103.1532882-3-jnieto.alaber@gmail.com>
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
In-Reply-To: <20261127120103.1532882-3-jnieto.alaber@gmail.com>

On Fri, Nov 27, 2026 at 01:00:35PM +0100, Jose Nieto wrote:
> From: Alexey Romanov <romanov.alexey2000@gmail.com>
> 
> Now crypto module available at G12A/G12B/S4/A1/SM1/AXG.
> 
> 1. Add new compatibles:
>   - amlogic,g12a-crypto
>   - amlogic,axg-crypto
>   - amlogic,a1-crypto
>   - amlogic,s4-crypto (uses a1-crypto as fallback)
> 
> Difference between this compatibles:
>  * Different registers offset and the number of setup descriptors.
>  * GXL doesn't support hashing like the others.
>  * G12A/B and A1/S4 crypto HW don't support 192 AES key.
>  * GXL, G12A/B and AXG require a reverse IV key before processing.
> 
> 2. Add power-domains in schema, which is required only for A1.
> This is specific vendor design: in old SoC's power domain for
> crypto HW was not configurable, but in A1-series it is configurable.
> 
> Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

Also, missing sign off.

Best regards,
Krzysztof

