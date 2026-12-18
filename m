Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583436;
	b=fwmGWigG3Qf7O+XcRmEQ5eKKS9ta3+EKLncUqeGFjHhA4kE3twGjPTnl2jIkdNYZ+W/S
	 HwQInWhVLt0he/sagv0Hcyfi8ugVl8JOLV0LyfOR0zxSutNq+F7XH+9LcpUYEU+zyp/uR
	 1skwYc8KnEWbUFDy+0VcldLSCEI8dg4363Fm1htpanciRfA61+JnTeiELQM5VGReb/Hif
	 pgua1cQme4H1FNyaRfp4Oam/V0GJiAqp0WrLVAjVC1aY11QXJrwFqa/rGNazJXbBtrduL
	 vruSDn6AmetH9k1mSdf7yMtCIIB8shf6i1e+57of/3MOGzkXgrN8/iM3XHHjbMzg2fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583436;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=SgpgkXriJQjFUVJvFC0E7qH0wMlLfzqPh81mIA+rtnM=;
	b=XKqh1MJ/gF3ATTjddMmKG/3WnOhukW9BIX4c6FoKX+IjHKUq3lR6LfqN9cpoChwVJceV
	 dS3X2lsdvfwMUQMKmMC6X3xb0CTyl7mBkj0KjAe9Z3EDr5zhS7UZJM77IS2xaQ+7OweDx
	 5WHKpA/DK6Ov88ozfyXr8rj2XPfyqjASPLSqpDi2gUGE+hlLO8HO3UAt0SEugOtBbgeSZ
	 6Arz9jqKtlfWIshFSCT4bhdW/Sit0syYAK3MIEwAMMjAt6LjIIGt6g48ViBkZlSgICU1j
	 yPPi7P5cgkTHPAZrYKINMZCfJMaYlbClKh4sqpYzx5kq+VOzd7INfq3KNVYKgrTngdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BY0wbFZv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53387606A33D;
	Fri, 18 Dec 2026 08:43:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BY0wbFZv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BFB61F000DC;
	Fri, 18 Dec 2026 08:43:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797583436;
	bh=SgpgkXriJQjFUVJvFC0E7qH0wMlLfzqPh81mIA+rtnM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BY0wbFZvcKnjyho2nuQEf1PI0wBwkLGKbjFQJcGKF199lGWrYZtBZu8vmn/XtcXcD
	 5It2ddNxukTG4VFdS4vLtib0brGavI99MerIDQvIfIfw+eY/UqD0Zq6n8sd5FJJbsQ
	 zd9D78u2DTOFl9dbHZ6o41V96AHWyaHtooW9nbTd83BeYPdvioF6v0NvCIenQa8p5W
	 dP82YBw5mxCmuDVpcd6dNEPvT/fqSXAvZsyvuSmfbrYzlrzgHTEGZxCJfFrB4BPlI4
	 wEFBWcX75zDmGULLJLonGDmY3Mdjnn8irnQSzK9E8hw4pNzQA6WKSnoiuzC0vzgoVq
	 fRrQN8W/ywlCA==
Date: Fri, 18 Dec 2026 09:43:53 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
	"David S. Miller" <davem@davemloft.net>, Radu Rendec <radu@rendec.net>, Georgi Djakov <djakov@kernel.org>, 
	Viresh Kumar <viresh.kumar@linaro.org>, Srinivas Kandagatla <srini@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Zhang Rui <rui.zhang@intel.com>, linux-crypto@vger.kernel.org, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Wesley Cheng <quic_wcheng@quicinc.com>, Robin Murphy <robin.murphy@arm.com>, 
	Rob Herring <robh@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Abel Vesa <abelvesa@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	Will Deacon <will@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Robert Marko <robimarko@gmail.com>, Vinod Koul <vkoul@kernel.org>, dmaengine@vger.kernel.org, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Lukasz Luba <lukasz.luba@arm.com>, linux-usb@vger.kernel.org, 
	Jassi Brar <jassisinghbrar@gmail.com>, linux-arm-kernel@lists.infradead.org, linux-mmc@vger.kernel.org, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>, Amit Kucheria <amitk@kernel.org>, linux-phy@lists.infradead.org, 
	Guru Das Srinagesh <linux@gurudas.dev>, Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, 
	Manivannan Sadhasivam <mani@kernel.org>, Frank Li <Frank.Li@kernel.org>, iommu@lists.linux.dev
Subject: Re: [PATCH v2 11/22] dt-bindings: soc: qcom,aoss-qmp: document the
 Camano Always-On Subsystem side channel
Message-ID: <20261218-noisy-invincible-pelican-cedcbb@quoll>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-11-05cf157bf454@inferno0230.in>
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
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-11-05cf157bf454@inferno0230.in>


On Mon, 14 Dec 2026 11:06:29 +0000, Aditya Choudhury wrote:
> Document the Always-On Subsystem side channel on the Camano SoC.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/soc/qcom/qcom,aoss-qmp.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




