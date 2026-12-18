Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583614;
	b=MyVYqUGmX0APdDwRYJcD9WAmX2SAKxCCV7Al553e+2cAs+jwmNa+uURGZ1bjLgmSFcdn
	 krLvflZkUHR6kRrKrzBp2mdQ1/9pC+JF9++nwRv66cB8cJg1oTZ5sTEiecUyZedxi2EmH
	 p3RUrup2dW3w9DOSqOwfu9TKgn9dLGRwtI1ldGMgjbZ4nLOomZ31ABq7foWtwQxH6HWin
	 hKhV5xLaXAN2GrmGk5XzfiGWT7UVMJmAmBfYnjS3ONNqmsBld1QiRn5wsUTdl7Xe/N3zy
	 U19ZqI9yHOQESB+oXqxyvLbiM8AKxg2j9FVQSojpwrx3A/ZmUbwnDVO0sOBJejLggMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583614;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KKWai9Lv40OPhYnwTKYmijPz5a7T2RbXWfPYytknWgQ=;
	b=Eor3hPbW1kwqiJJgch4wSnr2NX0uJvbW3Z5KBqagxHkNvZZI+OKU0ClSgYlGbjd34esz
	 /ItAmrotZuPTkj+QrukfHquaJsJlEAKyEGgJ7k5CdJDrAVLWEK/6srDrJpy0Sz3tWHfJV
	 1fjuK/vhYUjnO4pt16LWTP6wvXoHki4hhJfHUc1alEiXPxrtTraClgMZ9K9bf72D1jSlU
	 ekvrOF2pompdjHKCjbzC+7VBh4EQ5ADlcxoX7FaYNi3Q5MH6WjwFFBYZduN40bRe+rokp
	 uQgTFQj6ewfZX9rtZOkr+ZiZnujzvRfkS+XqYwmEQP/N7viUN6JETC4xCelclyCWkBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SExulrtA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7524B606A33A;
	Fri, 18 Dec 2026 08:46:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SExulrtA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3BE41F000D9;
	Fri, 18 Dec 2026 08:46:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797583614;
	bh=KKWai9Lv40OPhYnwTKYmijPz5a7T2RbXWfPYytknWgQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SExulrtA78Q4i2nC5vA6UBRYt4+V3Fg9FwJWGyyDYynJigOFnhDVwIZ7XZuGLJRKn
	 VXEI2Sa3zE1CtdTeSyw7ooBDXlkGdyR+mvTJIX6hsfDjKKcPYl61TgBbMBwI55ytxN
	 K4F+NOQfgz9sh/S/i3q1aKqW/veNpuf8IWUakX/ZWYs4Ta+B4NgcJG0AzL+8SUxwB/
	 B/r8D9aqPcEITYd82VgIzQXRf/5Qr9oQoV53ROsFFzLa6TsxuI3X+VShF9kUzSuUss
	 MJZ6UZx/Vwv+6Jf7zD2E7MOig5bp+8psdCeErBZMQdKdhNx4XVjxOBtmlfUwGF7cw9
	 /DwPjb0t248RQ==
Date: Fri, 18 Dec 2026 09:46:50 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: linux-phy@lists.infradead.org, Bjorn Andersson <andersson@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Georgi Djakov <djakov@kernel.org>, linux-usb@vger.kernel.org, 
	dmaengine@vger.kernel.org, linux-crypto@vger.kernel.org, 
	Wesley Cheng <quic_wcheng@quicinc.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Srinivas Kandagatla <srini@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, linux-arm-msm@vger.kernel.org, Will Deacon <will@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, Guru Das Srinagesh <linux@gurudas.dev>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Frank Li <Frank.Li@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, Viresh Kumar <viresh.kumar@linaro.org>, linux-pm@vger.kernel.org, 
	Thara Gopinath <thara.gopinath@gmail.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Radu Rendec <radu@rendec.net>, iommu@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Robin Murphy <robin.murphy@arm.com>, 
	Amit Kucheria <amitk@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Robert Marko <robimarko@gmail.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Jassi Brar <jassisinghbrar@gmail.com>, Vinod Koul <vkoul@kernel.org>, Lukasz Luba <lukasz.luba@arm.com>, 
	Herbert Xu <herbert@gondor.apana.org.au>, Konrad Dybcio <konradybcio@kernel.org>, 
	devicetree@vger.kernel.org, linux-mmc@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>
Subject: Re: [PATCH v2 06/22] dt-bindings: mailbox: qcom-ipcc: document the
 Camano Inter-Processor Communication Controller
Message-ID: <20261218-authentic-crane-from-mars-3bd150@quoll>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-6-05cf157bf454@inferno0230.in>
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
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-6-05cf157bf454@inferno0230.in>


On Mon, 14 Dec 2026 11:06:24 +0000, Aditya Choudhury wrote:
> Document the Inter-Processor Communication Controller on the Camano SoC.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/mailbox/qcom-ipcc.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




