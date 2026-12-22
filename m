Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928254;
	b=A78VBY6uyVnut5vEPD5U7tzlncME86zQKLjiRY0Dio69oPakfeOI2I3JAJxzbCbLeT2g
	 CXvxbJH6McW7iRb1JyvZl76X5O5lcen5Gn33gHp34tvB3f5bsBiCu3CBJJQIDYHaln15Z
	 x2+NeR5XLTWm1XUYERJf/L7UOxmEW2cYiQ8UK+oeiMlwjJAx6Bwf834diAjMud1knpV7V
	 CS/++TOHN7WzkDN9XBJCc1D7YXZ48hZbD4fdivLH8ayp9sM+L/7UNUi/WrZtjSkUanft2
	 De7wUKKTjUIO1Z8aYUNPRH0Ht/qWO0WrvyeQ7vmGYvwPiPqG37CG5bk03b7665dCtWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928254;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Bty3AlqHk0kafgU9Qf6Znb92xsjIcKcp1kw77EVbQzQ=;
	b=zrGCVVwL0G0hAxgR7m3oCYne8mwSB2HTGdRRNgaj5KGWppDSXu3b5XoKPPHtWWhLjLGS
	 xpoi0yu0uZNpixamz0d9ZrfExWT8yzU21lSV7MwmCezHFvj8YRLVI0kl2vHm+d4NLqGDI
	 avpm9ygvnvpt17QUe6snRV3aLbRMtSSp1FbpDgTMGfmiIXzO+RJ5+RpPA3QdPMITad2mD
	 uX+LyHzMSu3/foNXSKOCjkJIQrXOk4+9aW2YVV3vKtJQdRksSA89RQzfAa/8+q6jCM68H
	 TpmG2s4BaqU3gxI/1J03JxnP92p4r6asTafrDFhjcde6XwKlUZPRU0m8vbTPg3e1yUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FvPUUeI2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9872606A680;
	Tue, 22 Dec 2026 08:30:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FvPUUeI2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7083B1F000E8;
	Tue, 22 Dec 2026 08:30:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797928254;
	bh=Bty3AlqHk0kafgU9Qf6Znb92xsjIcKcp1kw77EVbQzQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FvPUUeI2oLl+aOhCPf4PXuHGlIbSVczejA19/FMQIipbTjNsQAMBdzU5E/8IiGYRt
	 zEA33bc8d1uPYZbc3Zczkjwem6auPkBD/17V+pEOIexpEPh9wI0F6RFF4z8FyQjpUP
	 gyJZoeJZ7xp2JuRBueT6suv61LSYb1SHHJgpqOBzlUfNFupgLWkc/YIOZuBauJkwBQ
	 tO/KQjbzhsO8LJrx22YCDQ+BNLxs89J7VExt1+WoaA5IsbIARrN6DRcojsP1zUPWE1
	 A7cqvgqq78qb3tVN+2IDb5QHDu7ve4fHuTxZch98Nl8bwQtNrI1nNtepU2EKlUbfV7
	 yuJupYAp2WeIA==
Date: Tue, 22 Dec 2026 09:30:51 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Radu Rendec <radu@rendec.net>, Jassi Brar <jassisinghbrar@gmail.com>, 
	linux-phy@lists.infradead.org, Conor Dooley <conor+dt@kernel.org>, dmaengine@vger.kernel.org, 
	iommu@lists.linux.dev, Amit Kucheria <amitk@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
	linux-pm@vger.kernel.org, Will Deacon <will@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Georgi Djakov <djakov@kernel.org>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-usb@vger.kernel.org, 
	Manivannan Sadhasivam <mani@kernel.org>, Srinivas Kandagatla <srini@kernel.org>, 
	Vinod Koul <vkoul@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, Robert Marko <robimarko@gmail.com>, 
	Bartosz Golaszewski <brgl@kernel.org>, Lukasz Luba <lukasz.luba@arm.com>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
	Herbert Xu <herbert@gondor.apana.org.au>, linux-crypto@vger.kernel.org, 
	Guru Das Srinagesh <linux@gurudas.dev>, Robin Murphy <robin.murphy@arm.com>, 
	Wesley Cheng <quic_wcheng@quicinc.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	Rob Herring <robh@kernel.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
	linux-arm-msm@vger.kernel.org, Abel Vesa <abelvesa@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, devicetree@vger.kernel.org, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Viresh Kumar <viresh.kumar@linaro.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, linux-mmc@vger.kernel.org
Subject: Re: [PATCH v4 05/21] dt-bindings: qcom,pdc: document the Camano
 Power Domain Controller
Message-ID: <20261222-elated-glistening-wren-fc7ac3@quoll>
References: <20261222-sm7550-soc-id-v1-v4-0-69333fbc3230@inferno0230.in>
 <20261222-sm7550-soc-id-v1-v4-5-69333fbc3230@inferno0230.in>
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
In-Reply-To: <20261222-sm7550-soc-id-v1-v4-5-69333fbc3230@inferno0230.in>


On Tue, 22 Dec 2026 03:58:05 +0000, Aditya Choudhury wrote:
> Document the Power Domain Controller on the Camano SoC.
> 
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




