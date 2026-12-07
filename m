Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655427;
	b=ylCbdHMIPH+LsfTmKmeVKCoq35BDqjwF/ifcc6hhYxZUscTSR0ovbKW4ddrqtSn0cSRS
	 xpK4zunkNPfOIn7YUGXvMe8m0zFuszAH9zR4IYsZ/w8DRmcnEIzcc4b9pro97IunGX1e4
	 TaEtHgV76Ez9wTB8lfzwL7W3dHFLzD0ujcS3/+Gs8IL9XTC90A45hJhmksV8304wbtGTV
	 /0yyvfmNnvzu2ww/vxplyv/A19PBxaqGeQVMWigK238aTnbjMTW0z9QubXfSoZodgrHCI
	 Z/wHLgZ3xwg7M9X2PvA1ijVcyImYNw7gysHY6a6+2p0xyI5I2LkySrhRpJjloO7NORg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655427;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=m0VlylRZVz/Fj033d0jTvBl8CMiNrOJlNMkNyIJacdo=;
	b=TZFhez/vFDho++Bm0fvcgkikBhASQS1zVoGVWY6xEWlbgWw3tNMacjp5JixkwWCXa/8B
	 RCjnao/uAsOJ5xuZKXP3C49wKz39HUNGAqTM8OB1nCmS4dJVyXqzHaXgwzShKF7ONYIjH
	 au/5kizPs7kbgJJfgbw9oYgEJtaaP/1vtL4H8OtK6ArUd5udRKTqVyxVSPbcDmDtNcRFz
	 Cu+ckPjaYtZwaynexIV7Y+G2IuTU51PxLNH4TXBe4s42M4rLJu2MD89bUQOgfD/yasGsP
	 c72qgsM+2A8ifKORDOwgZ63QLFAFuZsTQdO+PKBc6plD7JuY6ONubZyC3skWDx8dk4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yisiwd4k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C473606A6A2;
	Mon,  7 Dec 2026 14:57:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yisiwd4k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B117D1F00936;
	Mon,  7 Dec 2026 14:57:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655427;
	bh=m0VlylRZVz/Fj033d0jTvBl8CMiNrOJlNMkNyIJacdo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Yisiwd4kJmAThxVzazBLNBeg4gWNrAwH5C8v3c4N+sjvFWsQbwnrWx2mmmf2O/BB1
	 /yXR5n8ryiPVUxMwGe7SJ0V4VLuA668XowM5C+kwRLItHeOqA9kiRbbyOrL4q1IAam
	 YpMqPDsETijlgAbUFfF9iCrtvOhkbm+aVjYxKA8O7rJvUgUlJkOxFlh3rebfrI9X7f
	 j9gxZ8MLpJ8q5o530R0ia8Td+vKYaQ6A8WVRZEGFtEjlmjXLgLUsdpex/CvlijjLBF
	 WdamJe0uTfzMm2md9ZGGVuTh6RfpsmQBYq8+uoigrGwCZhOxhuiRIH/WpBI05jTfYi
	 yY+b/+wxOOktQ==
Date: Mon, 7 Dec 2026 08:57:05 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Fil Dunsky <filipp.dunsky@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org,
	Olivia Mackall <olivia@selenic.com>, linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH v2 1/3] dt-bindings: rng: Add Cortina Systems CS7542 TRNG
Message-ID: <179665542475.4058350.2054796541232527089.robh@kernel.org>
References: <20261124-b4-cs7542-trng-v2-0-0192937b44be@gmail.com>
 <20261124-b4-cs7542-trng-v2-1-0192937b44be@gmail.com>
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
In-Reply-To: <20261124-b4-cs7542-trng-v2-1-0192937b44be@gmail.com>


On Tue, 24 Nov 2026 11:20:19 +0300, Fil Dunsky wrote:
> Describe the Elliptic TRNG register block and its reference to the
> shared global control syscon.
> 
> Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
> ---
>  .../bindings/rng/cortina,cs7542-trng.yaml          | 43 ++++++++++++++++++++++
>  1 file changed, 43 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

