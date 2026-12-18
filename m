Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584047;
	b=cIZfKbIhe2ONu9DBbeAlcbN6Mu5YzOeAicoR7vBVvZOLnFS6aoe1f0lB2f992Kf+Km9a
	 7bXzSiPexwIfxAeeGOTXQxiWsoYpoalyTGDG/2xJX120lisI2xmN1nCNKe2JD/XEWuKb7
	 E70o/4enh+e6qHcUj19iEWP+YKfgV4qUpBHTkUFpRTUr/34I7hnlunLhvdWQUhQ7rsJtP
	 SQPBr571r/88Klym3CNkBCUJnlxJ0i/hhFVlPS6Urvxddpp5ewdi1PEJao4ylmdpoO2wJ
	 ncxqBgl+lg1bUGgpqy07sgXIovHrjbSRiZOAi0ii+p433ZT8+z9I08UkMgXQWIgO9RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584047;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=GxhbcPw/aEzTMxzGmcO1WzAgZy1k4YYVXjRQsqmVMNI=;
	b=HipSHP3igNlWWuihTobmbHe1nGIjUoytY3ympYiqJ2KCI7sV0XPNZM64r5VIbcTsN4gx
	 oXgdMpUC6nB4Vyno76N2jlpQeX3zGdvJuShjGjlyMOH6VOs5jEX1+Eit1Clf9Gxv22L1b
	 ijDTGLdhzw8ZY4UdsyBIldQ3SkKB+kluBlRVp8kVgbR9QAACX8iY8CSnmgjcp7abfYtEY
	 KbhzeInFsChoMlfLxwkx//9Nck24hmmNcB+CJeytfHAmymsLW/Pdyt5206M7/tBcTWgH7
	 n2Pq9I+Mh9K5bTHa+1iSll6Yzal3Ikx/Io233Y7W0jKj98vlPUkmIrVASEF7ntxslig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nElOrWhN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2406606A32D;
	Fri, 18 Dec 2026 08:54:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nElOrWhN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DD8A1F000DB;
	Fri, 18 Dec 2026 08:54:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797584046;
	bh=GxhbcPw/aEzTMxzGmcO1WzAgZy1k4YYVXjRQsqmVMNI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nElOrWhNBwIYZPZTLVeLFECN+LhXkWAYoKcQvEb0sE9f/7siaqx/Ukc+ittlr5aGQ
	 4XWzUDlqXt6/TxC836BKmEZ2BMw9Odp3b0BhqSKNmBrbiqYG/gZSa6rjAUnp9kh+SN
	 6oQJujZWyHMU6R2dkeKjsjEXSpk01d0aKjmneyvyqeGGBbMjaELJNxAV/1kAI7Rq/g
	 X/GFTBdj7euql/Q4/egUqMCvsCKPZ29qRZss7J6x2GMd4f2yPefQHH5COCH4orljzj
	 J+fzMK4hdPUoNHNAm9VcBmrLoA30zVxBSRLMhYsBZlgVz+dZySP3SQpP0+mv/SdHHv
	 E08GIcrlmyS6g==
Date: Fri, 18 Dec 2026 09:54:03 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Frank Li <Frank.Li@kernel.org>, linux-pm@vger.kernel.org, 
	Zhang Rui <rui.zhang@intel.com>, Georgi Djakov <djakov@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>, 
	linux-arm-kernel@lists.infradead.org, Thara Gopinath <thara.gopinath@gmail.com>, 
	Vinod Koul <vkoul@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Srinivas Kandagatla <srini@kernel.org>, 
	Robert Marko <robimarko@gmail.com>, iommu@lists.linux.dev, Rob Herring <robh@kernel.org>, 
	Jassi Brar <jassisinghbrar@gmail.com>, linux-arm-msm@vger.kernel.org, 
	"David S. Miller" <davem@davemloft.net>, linux-mmc@vger.kernel.org, 
	Neil Armstrong <neil.armstrong@linaro.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	Robin Murphy <robin.murphy@arm.com>, linux-kernel@vger.kernel.org, Radu Rendec <radu@rendec.net>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, dmaengine@vger.kernel.org, Will Deacon <will@kernel.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Wesley Cheng <quic_wcheng@quicinc.com>, linux-phy@lists.infradead.org, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	devicetree@vger.kernel.org, linux-crypto@vger.kernel.org, Amit Kucheria <amitk@kernel.org>, 
	linux-usb@vger.kernel.org, Abel Vesa <abelvesa@kernel.org>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Lukasz Luba <lukasz.luba@arm.com>, 
	Thomas Gleixner <tglx@kernel.org>, Guru Das Srinagesh <linux@gurudas.dev>, 
	Herbert Xu <herbert@gondor.apana.org.au>, Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH v2 18/22] dt-bindings: interconnect: qcom-bwmon: Document
 Camano BWMONs
Message-ID: <20261218-banana-saiga-of-awe-4cce4c@quoll>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-18-05cf157bf454@inferno0230.in>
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
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-18-05cf157bf454@inferno0230.in>


On Mon, 14 Dec 2026 11:06:36 +0000, Aditya Choudhury wrote:
> Document Camano BWMONs which has a BWMONv4 for CPU-LLCC and a BWMONv5 for
> DDR-LLCC paths, same as SM8550.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml | 2 ++
>  1 file changed, 2 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




