Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237447;
	b=xgB51e8PjFHw6JrM+/DUNONRrxnBqH4J4OZKpEDSusf3fJtbmu3lOv942SMWXOqd+qxp
	 qzndrx2UWqbAQvIgSu29FRM4QuxDcZIys5+7Qq/GyhIkCOwlfBkdFCAfBIo4WyxZ7PB9Z
	 4LeAdzjpfHFEO3WCUvnoVfuQCPEESPci3x6vRHa3sQtCxdlmTkUn+1cgazSGkSl41AB/f
	 q0RjdZ9ny+hOk+k/y0Dh8JlSlw0bApXo8EdIv+0LGCxwz7EodTl57B3IvWPVORGX5dggK
	 Qe9yiGBwOegHgJZjyskkKg9iwv91Ks1xSSz3V8mSfI8xKK4XzTm807eyAq6SV/zNNrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237447;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=onQ3pqtgXP3nVjjYLwc4Q3fy9TxL61d8x1LIg+F7ypY=;
	b=UpF4f5lHp1SIaAYCdGLnxE3C72x1Ooe4jxRmag91LewN7C0gVtvSv9YhjH9JKGHX0hyJ
	 lzdQmgPty7xuiAn9JL5Axd4373K1B1DV7k8Qlnzo4azjPK57xxznChk2x1aAgo5xtzlEn
	 C6Lkf8RKBQ5bWr8a1TRFVglvdOgKF1fNCab4s9TURRCdpPyRnnmWRGnvkGsu726x5/N+Q
	 FzmmuGrjEyRacK0TRFcHODDXMw2oXEcdn4zFvdPVewp6EApN0ogigekx0ktsgHOdGccPs
	 o7FokRx7immSxVsPXHZtcw4vFALAfYK0HtMATamdH/rTyghQnF/SU5UsqYV7iC7Jbfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="B31z/c98";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 28B7B606A31D;
	Mon, 14 Dec 2026 08:37:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B31z/c98
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 529A11F00936;
	Mon, 14 Dec 2026 08:37:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797237447;
	bh=onQ3pqtgXP3nVjjYLwc4Q3fy9TxL61d8x1LIg+F7ypY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=B31z/c98ooMr/vJPrMtO2dJ95l2opJIKcWQxTyExGlxzN+KPK1QEBPe765NTvOojD
	 zmsMgtZpWiFSNuiL4N9vaJGUf4z+UE2S1rDPLEulwKaC6xQoBJjMXzX1PuuYqACaTD
	 OpIf9VkaBoCTXr8Z8rFYkLgnNyn1t1IO2iLcw97kbnZSEuqJfCLSWYcSYrt2RGlwub
	 xDVvJpzoOeVWgB1fcjm17QSyv6c7mB1A7WccGqISgpVdZgDyx8WyimUsPEksSnzVMc
	 vwEIhn+kPZbaWzLvY+Z7vFVdtzA17mveenajvwy+rjoEMhQwvLXddY8NKkkhD12g/c
	 UOg6qVh2KkZzQ==
Date: Mon, 14 Dec 2026 09:37:19 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Thara Gopinath <thara.gopinath@gmail.com>, 
	Herbert Xu <herbert@gondor.apana.org.au>, "David S. Miller" <davem@davemloft.net>, 
	Stanimir Varbanov <svarbanov@mm-sol.com>, Eneas U de Queiroz <cotequeiroz@gmail.com>, 
	Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>, Eric Biggers <ebiggers@kernel.org>, 
	Demi Marie Obenour <demiobenour@gmail.com>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Russell King <linux@armlinux.org.uk>, 
	Abel Vesa <abelvesa@kernel.org>, Udit Tiwari <udit.tiwari@oss.qualcomm.com>, 
	linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org, 
	Pankaj Patil <pankaj.patil@oss.qualcomm.com>, Jesse Casco <jesse.casco@gmail.com>
Subject: Re: [PATCH v17 0/2] crypto: qce - Split the crypto driver into core
 and crypto parts
Message-ID: <hh4z7dvzfcq6hxqohkooikgwqdq7ows6is3jzxqrottrm5lb6a@hfjuq22ubd5e>
References: <20261209-qce-fix-self-tests-v17-0-7845dd46b078@oss.qualcomm.com>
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
In-Reply-To: <20261209-qce-fix-self-tests-v17-0-7845dd46b078@oss.qualcomm.com>

On Wed, Dec 09, 2026 at 10:48:42AM +0100, Bartosz Golaszewski wrote:
> Most users don't want to enable the crypto features of the Qualcomm
> Crypto Engine driver. However, they still want it to scale down the
> interconnect votes to 0 when unused. Additionally, more features for
> this IP will be supported in the future (for instance: for secure media
> playback use-cases) but this functionality will most likely require a
> new in-kernel API.
> 
> The best course of action in this case is to split the driver into its
> core part and sub-modules providing additional functionalities
> registered with different kernel subsystems.
> 
> This series contains a single fix followed-up by a commit spanning
> crypto and soc drivers doing the actual split.
> 
> Merging strategy: with Acks from the SoC drivers and ARM-SoC, this
> should go for v7.5 through the crypto tree.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---

Bjorn, Konrad, Abel: this has cleared sashiko now. Can I get an Ack for
the SoC part for Herbert to take it through the crypto tree?

Bart
