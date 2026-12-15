Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341262;
	b=kO2gs2NzOb0KIb7F7NDlBvl7M0NoC5dqNqRGcUj03sqWp+CX94ACjX5X5goHyYqxYPD3
	 QoaFYIPxtd9eXQ9nJAX23A/+gkfIukOki1XKiLll71c3itVCfi0UApgcG8TEAzo2VksPu
	 OOYY7jfh1Vdqqu7hNSkOr/olUHbfe9cuJnuaHG67QyRyV6cwgGnqx0RWHXWtTsSEhrQLW
	 X7i0kXKke3UT5yZHZ/WQMA+uPvy+8yp8i/3Aqj/p711wgY2difisyDh/aLCgv+/Jh5NHa
	 o7dqmZ9fUdu9WmiAfEKHoIuo1GJQzCmbOvVnTTD9FCVg6aBlSRxSx8huqDB4JfxEeJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341262;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=IiUI/Lh9z8Gye/0SSFx7OBec3KN17sglqbxRnKDk+t0=;
	b=ynraytOjCXk65n4RnNHJ4nrMJsZHLnCUlrEiLlZcIFoMxcTzHQeZXfdUDqnb/h7KOrK2
	 uFn1Gz5+i5to7BELHeczXhtxo//qxxO6FYWLMuB5q617zpcqDwoOML8GcUGnl7vHhBohN
	 JVvSK4li3CGJDCXWH8k/mvUOdkpTtFle0XtR2KesQuCfUln5BX47m0YBkdgKZ0SdAYucr
	 xikvn6YrzkIrVnos1LXijxbUrC4Tq1UySTRdU2Jj1qLy3nuKK1yLCnQglb3sUeg8VRs8n
	 ZFXq71Dcpn1kTFadisiJ6vy5utMA5uwLZlSFm3LdPFTaMqmlq6EZCNp58dbLDp2VT7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eoyxGsXW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id E032A606A332;
	Tue, 15 Dec 2026 13:27:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eoyxGsXW
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 4C7DD1F01567;
	Tue, 15 Dec 2026 13:27:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797341261;
	bh=IiUI/Lh9z8Gye/0SSFx7OBec3KN17sglqbxRnKDk+t0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eoyxGsXWqpvd/ClE4JjHP6oJ1mNxdnHbu0/B+4yT8K0SELOaUSmVKxdStY4wHv+Xn
	 HLrPSRXIKKgYyxMm3bM++vDGDqlp7KPljWvA6YtzzkTbbEg9GRbBtSVVsjnyNF2i6r
	 aKiR8kjSWAOvbIZqEtCk7wMREIsgrMHO+5vcMwX5zTxtXzZ/QNqR9vgagNWl+fGcJq
	 VUWxEx18/Eaj5iUqH0184wyrOFMoKDNe2PtQgZ/moQ/X/RU9gfICnQQ5n4UWRSxOxh
	 X3iWoyrTvfTdkbDJBoJZ81SaWhAEMR7bZm93J/tJ8ep1aBhSR6SIS/ZXCBY2km8EwS
	 81qbr3EHSd6Jg==
Date: Tue, 15 Dec 2026 14:27:37 +0100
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
	linux-mmc@vger.kernel.org
Subject: Re: [PATCH v2 09/22] dt-bindings: crypto: qcom,prng: document Camano
Message-ID: <l3wgxodckppaul6n3bijinsvto5xezdqhpacxhfs2s3bz4g2qz@xrw47vrfwsqu>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-9-05cf157bf454@inferno0230.in>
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
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-9-05cf157bf454@inferno0230.in>

On Mon, Dec 14, 2026 at 11:06:27AM +0000, Aditya Choudhury wrote:
> Document Camano SoC compatible for the True Random Number Generator.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
