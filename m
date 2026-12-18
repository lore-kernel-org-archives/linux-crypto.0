Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599089;
	b=T5ZCu2YnbQjF/TAC26UX6Qhk4MR0gNfrDasFarl73LuVhR7wBd0aV2yWfPOnLq4vJxaX
	 CRBWRPLQii52cwMCpZQonlodyc8n+RyejuM+Mvg0L2r2ZH4U4vAiEH67Ga5f2crL3XO/h
	 M1vAP1mBGJI2b1fy9a7/A8a5uBjnhXMbsEeKMVXumTMs+pEd112sAP/0aJz7M94a/dBGn
	 1H1zKI3UzVElpo38o8437CxmQmziylU2cnQvJ6PJ+iHw2inCM4l7ZfTDZOyBWPFA+JPzr
	 T8qyuVlUmhuTAOmj/QDDIk7PYH+w6h5NIlu2srXY+Ch7jwMGIfFYyriacI2ZsAQUY8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599089;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wSYW/5sYRNYlufwuQ3eeF7mnHU1ZUc7N3iwG7rGRU+A=;
	b=XAqynwhEhMkWQ0VPvVcRn4+9xDUDrjJi/NWJ6cqiN8Q6yAX0VoeSyoiQyR+ilPfODWqN
	 v51IVbiiPhoi1DhcR1sEIntcVLwbhEB6vKNoV1uItcePaTOKUyW8sgZl6+CDEqRribklt
	 9OHjP93Stx9bjQZEKMPkMmuHlcu/VslvJeU8ZHMTiZG0A+MUnT0oPNqaovBidg0tCH4Fe
	 LeMZg1FH2aJgo11SpxpnHt1paIVUY7xfQxWVlAQ+Q9RCxHyBAqPiRToyAxkFtopT4k692
	 iD74pYlIN9kXp+te9idRQgZvglu9nvGj/y2GAblNI8gkar+cIYzZvvTMKWWN7hQoRgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WpPbSzmq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 2D234606A696;
	Fri, 18 Dec 2026 13:04:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WpPbSzmq
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 55BF91F000DE;
	Fri, 18 Dec 2026 13:04:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797599088;
	bh=wSYW/5sYRNYlufwuQ3eeF7mnHU1ZUc7N3iwG7rGRU+A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WpPbSzmqoPZm1FBo+3voKkhH7ObUOJOwC3LHxgEHBFATfoS0dnnUG/1vwYnvI8DMx
	 EnA91OeuLoM3OUOpSwfs6wIsm5o8NV0MFSi+5v+4jpwHKaYz5KljiMaUNQ0AZHjCIb
	 T3BXLi1eoOq+Q3f2rUSwER7ACFbMTLpreygxtZTxvZ1eQMJ1O1D8RHNjAhrjlPwC1r
	 IfeUU5Xrg5ADrUWCz9z9kz/3tXMcNVaXAtVzX+346kOwJ/rkeq+4B3V5Mb7h4X/69U
	 Z/gW/toEFm32bZQ6XIQUFdSOvdLN7r9B0WHS2yQAwZDxpXhY1QGNaQmzxxBv5r6pzY
	 /5t5MVEI1pZrg==
Date: Fri, 18 Dec 2026 14:04:44 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>, Jassi Brar <jassisinghbrar@gmail.com>, 
	Srinivas Kandagatla <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>, 
	Thara Gopinath <thara.gopinath@gmail.com>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Lukasz Luba <lukasz.luba@arm.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
	"David S. Miller" <davem@davemloft.net>, Robert Marko <robimarko@gmail.com>, 
	Guru Das Srinagesh <linux@gurudas.dev>, Viresh Kumar <viresh.kumar@linaro.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Wesley Cheng <quic_wcheng@quicinc.com>, 
	Frank Li <Frank.Li@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>, linux-arm-msm@vger.kernel.org, 
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev, linux-pm@vger.kernel.org, 
	linux-crypto@vger.kernel.org, linux-usb@vger.kernel.org, dmaengine@vger.kernel.org, 
	linux-mmc@vger.kernel.org, Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
	Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: Re: [PATCH v3 01/23] soc: qcom: socinfo: Add SoC ID for SM7550
Message-ID: <4xqcpe2i2hdzdo7cjgg6mspvrufc274s2i4hwa47tfd2nvq4l3@tajycms2b2t2>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-1-33971f121835@inferno0230.in>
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
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-1-33971f121835@inferno0230.in>

On Fri, Dec 18, 2026 at 12:24:58PM +0000, Aditya Choudhury wrote:
> Add SoC ID for Qualcomm SM7550 which represents the Camano platform.
> 
> Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com> 
