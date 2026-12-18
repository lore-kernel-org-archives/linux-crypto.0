Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583436;
	b=pGloBFABgqtvdC8HsoDOOWCcKxsredzTUJK+TQrN+qmLzp/o1sMvWpOmSayQt0bUX+Xg
	 opVCbkkL3ooAKXff7tiixnUW89vT7lh36W2IUTgc7RQ35KcPKThTF27LjMBckptKSzbrX
	 sIJY7NebdEAr2fBnumozq0GXgy3BfUtJptwZ14pzpS1tqEGRZ5qRGYWB/M/E1TRePAYzV
	 4CdLZ7aWjScdy/U9Z6cnvzxcD6Tvb4s2mBa40kh3Qpq6MvkQhDl2kWv1+09sktFNqikTf
	 tEI2ABpKnThRuUEW7SMB2jQzedxb1tjapwJ2BWxfOyt48tzIVPuqCg421fUTJUJ9qyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583436;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vSMSxf4n3ycZJzTdhzxzN81KHBPQ8eC5puv4JtXiznQ=;
	b=e00rXPi+skrXoDULjLgGglQjeRchQoqt98YB+iQ31ToRiMRa9AoaT2MIONz+/A1we6Xi
	 9vGj3aegHJrJHVjY+qaagUyfMPAyhRzCqiierQDDmACMkA581Jyklfl7dCZjgJpoibZXs
	 vVwmJ4iiwE/i32aoQjkGMqKMyWMLVKBADc1QjBS3t4RYwzJnIKc9VBW9MTisOkHEY1DmS
	 QKilr/XfrcRDq8QJ89acYEkxzfqQ76Eyim9/7HKcDTLEnv2NTB6bM7sEACQ9ZG6pj++xz
	 gHvlHonD8yjjnmj2LGumbnVhl+nTCrU0V97AZcK8F8mGB6vMq4Gtms3nkfzSeCuoZQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IRoJTips;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42B7A606A338;
	Fri, 18 Dec 2026 08:43:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IRoJTips
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 258A31F000D9;
	Fri, 18 Dec 2026 08:43:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797583436;
	bh=vSMSxf4n3ycZJzTdhzxzN81KHBPQ8eC5puv4JtXiznQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IRoJTipslSGRJ3epJ8+3zQPtokznkSmnRL9K4gJDQn/2BuugUc83ixi9I7UpB45lm
	 Q6vEHIRY9cRECehwEJSN9ku4G8mSV7dWYERRDO2vlV3t2W2seq2S2mBgOvWPxd7NNq
	 MPF7A/cnfDb8zKFz5SB1KOH+NHMTv5Qo2xM7xfqqxmcrKv9KxJ+uwAtwuL6ibe0VLB
	 gcmnL+w7oiff0rv6YG3T1hLQgkzLIMUxWnvTV8uUaaKR5osoqQLGDqDsFlTahLvGJK
	 yOiug3kLSAPA7HTfJkgxzOXM2vpFvs93GrdkcF5uo0xqa0kkYI1AyMUM5EGJRR7p+m
	 IPMTBlN75+pDg==
Date: Fri, 18 Dec 2026 09:43:53 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: iommu@lists.linux.dev, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
	Abel Vesa <abelvesa@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Wesley Cheng <quic_wcheng@quicinc.com>, linux-arm-kernel@lists.infradead.org, 
	Manivannan Sadhasivam <mani@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	linux-phy@lists.infradead.org, Srinivas Kandagatla <srini@kernel.org>, 
	linux-kernel@vger.kernel.org, Amit Kucheria <amitk@kernel.org>, linux-usb@vger.kernel.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Robin Murphy <robin.murphy@arm.com>, "David S. Miller" <davem@davemloft.net>, 
	Herbert Xu <herbert@gondor.apana.org.au>, Konrad Dybcio <konradybcio@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, linux-mmc@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org, Radu Rendec <radu@rendec.net>, 
	Rob Herring <robh@kernel.org>, Georgi Djakov <djakov@kernel.org>, dmaengine@vger.kernel.org, 
	Will Deacon <will@kernel.org>, Jassi Brar <jassisinghbrar@gmail.com>, 
	Guru Das Srinagesh <linux@gurudas.dev>, Bjorn Andersson <andersson@kernel.org>, 
	Viresh Kumar <viresh.kumar@linaro.org>, Lukasz Luba <lukasz.luba@arm.com>, devicetree@vger.kernel.org, 
	Robert Marko <robimarko@gmail.com>, Frank Li <Frank.Li@kernel.org>
Subject: Re: [PATCH v2 08/22] dt-bindings: thermal: qcom-tsens: document the
 Camano Temperature Sensor
Message-ID: <20261218-dangerous-quirky-camel-eda6d8@quoll>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-8-05cf157bf454@inferno0230.in>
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
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-8-05cf157bf454@inferno0230.in>


On Mon, 14 Dec 2026 11:06:26 +0000, Aditya Choudhury wrote:
> Document the Temperature Sensor (TSENS) on the Camano SoC.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/thermal/qcom-tsens.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




