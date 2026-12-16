Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427320;
	b=zQwLRRHZ84m4fVUEHJiXs6TxfWGRi2g0V/qRPG9L+6VbPWzzuGMmc0b5rXAlb0yJkdx1
	 UCioG9QCw4enIxaq/MxnBGpuB/Cn3vEWHLlPggkQgraqmVz1GeqAJGYv0p9s+z9e3/Dkp
	 UuG3t1+qbxMkY/GQDyqsy98di3DykRu/nhQj/6BTGvhJA05TWpGco/psoWtPbg0vxApQK
	 +gw/eNw5Vz7eaQzVR0Ficef0ag5fmIlPBvdaZxMw82hZPol/LMXADDVCucwCYdYwfVs1/
	 EKmdyo5LR6oDzWVVl9SbjRB+TH+cXKrTcw1CuoQU53IS6/VpupcC9RbQOvcOhAiqq0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427320;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=B8nQtNcYmHWf+xOQKYNREjpEOOqDokorvsPQySll2Ro=;
	b=3W8q8SSF7M3gHBWr8bc64C+cp67s/d1DtNAb8JvpydfiI7+8nIxYqK1OMSCs1d4h14fB
	 cV3YFdP6lj4WdCrVqbHWYr2fZvL+bbrjZvE2UqMUbM+iQM73SbQQbbBJF4hDY/DxGwT5y
	 ZHftwWgUsKEznoqyXvBTCdShhAyfCUhgR6e0UOjhai46SKxqQc1m0GLmZ5a2YnP0z5An3
	 nXlHkU2yq8HcvsqGqAZhAX/vRErgWJAQmIDNr8c971V6QirWWxelJdLqSvvZvIxBYX8M8
	 5B67m13LvpTchYER5pHBPSckwLipfO1lqAma7X9p6ZS1r2wq3RiL5AjR3YTc1dE5niQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nZhlj9NI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 57B77606A320;
	Wed, 16 Dec 2026 13:21:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nZhlj9NI
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 9E9291F00936;
	Wed, 16 Dec 2026 13:21:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797427319;
	bh=B8nQtNcYmHWf+xOQKYNREjpEOOqDokorvsPQySll2Ro=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nZhlj9NI42FNna8QIB7eGVUiPJyFoLlfGqNhg8bxJCuTrSd2ZX26878I4Hp/I8+83
	 5qV5u9r89OcIls2RtZpHQXr9sS+viMeElWZJ78dMmOy6SASclsLYUIVCybyldesZud
	 b823YXpQw+zq/bZzk/OKSWyV/Th1qm4gWbLe/EtM7NSYmrLq4WGmHX1ZESFbYDTGms
	 ZsTiA4VvOED+7w8Hc2oGhlB2oPLvT8N9YF+sEz/wQpYe0T1CNvi1l3oPAsH9DjNMb3
	 eFVY7wvdKB3VhE9BPl+h9YjEji9LwHciBs3f27EyY4xMK0Lzz+ApUouRcsFNxwsc8y
	 gO95yaWosFsxQ==
Date: Wed, 16 Dec 2026 14:21:55 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Vinod Koul <vkoul@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Thara Gopinath <thara.gopinath@gmail.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
	"David S. Miller" <davem@davemloft.net>, Udit Tiwari <quic_utiwari@quicinc.com>, 
	Md Sadre Alam <mdalam@qti.qualcomm.com>, Dmitry Baryshkov <lumag@kernel.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Stephan Gerhold <stephan.gerhold@linaro.org>, 
	Bjorn Andersson <andersson@kernel.org>, Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>, 
	Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>, Konrad Dybcio <konradybcio@kernel.org>, 
	Peter Ujfalusi <peter.ujfalusi@gmail.com>, Michal Simek <michal.simek@amd.com>, 
	Frank Li <Frank.Li@kernel.org>, Andy Gross <agross@codeaurora.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Vignesh Raghavendra <vigneshr@ti.com>, dmaengine@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-crypto@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
Subject: Re: [PATCH v25 03/11] dmaengine: qcom: bam_dma: add support for BAM
 locking
Message-ID: <b26oaf37z3nfb3soenljxbljyybfgw73pr47kd6l7ivgjcpw53@yqjsma4kdb5o>
References: <20261209-qcom-qce-cmd-descr-v25-0-06fa78ed43f7@oss.qualcomm.com>
 <20261209-qcom-qce-cmd-descr-v25-3-06fa78ed43f7@oss.qualcomm.com>
 <ayGXfVPLFWGWc62s@lizhi-Precision-Tower-5810>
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
In-Reply-To: <ayGXfVPLFWGWc62s@lizhi-Precision-Tower-5810>

On Tue, Dec 15, 2026 at 02:39:41PM -0500, Frank Li wrote:
> On Wed, Dec 09, 2026 at 04:08:35PM +0100, Bartosz Golaszewski wrote:
> > Add support for BAM pipe locking. To that end: when starting DMA on a TX
> > channel (DMA_MEM_TO_DEV) - prepend the existing queue of issued
> > descriptors with an additional "dummy" command descriptor with the LOCK
> > bit set. Once the transaction is done (no more issued descriptors),
> > issue one more dummy descriptor with the UNLOCK bit.
> >
> > We *must* wait until the transaction is signalled as done because we
> > must not perform any writes into config registers while the engine is
> > busy.
> >
> > The dummy writes must be issued into a scratchpad register of the client
> > so provide a mechanism to communicate the right address via slave
> > config.
> >
> > Reviewed-by: Manivannan Sadhasivam <mani@kernel.org>
> > [Stephan: came up with the solution to write lock/unlock descriptors
> > directly into the FIFO]
> > Co-developed-by: Stephan Gerhold <stephan.gerhold@linaro.org>
> > Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
> > Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> > ---
> 
> ...
> >
> > +/**
> > + * struct bam_config - BAM DMA peripheral config.
> > + *
> > + * @lock_scratchpad_addr: Peripheral-local register address to use for dummy
> > + *                        write operations when queuing command descriptors
> > + *                        with LOCK/UNLOCK bits set. This is not a system
> > + *                        physical address: BAM command descriptors only
> > + *                        encode a 24-bit address relative to the peripheral.
> > + */
> > +struct bam_config {
> > +	u32 lock_scratchpad_addr;
> > +};
> > +
> 
> Sorry, I don't understand overall picture for this. Do you want to DMA
> write data to lock_scratchpad_addr?
> 
> if that, why not use
> 
> config()
> prep_sg()
> submit()
> config()     //switch FIFO to this lock_scratchpad_addr
> sbumit()
> 
> issue_transfer()
>

Hi Frank!

No, this is the address we put into the command descriptors used to tell
the BAM to take the lock. As the kerneldoc says: we need to do a dummy
write to the QCE registers and this is where we write to. But we need to
transfer that address to the BAM driver. Vinod agreed that the
peripheral config is the best (or rather: least bad) option.

Bart
