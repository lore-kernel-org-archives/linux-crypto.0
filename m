Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796152113;
	b=HsxCk0j03SLhd65iiFyxRgAF/kE00YRTyVDPx5qzDusyDbTf/uHRhb/lzNwqhGd9kgrM
	 kCmMqQnye57ZHMUzIUfxS0Ypyu9w13ul/OCVG1MIEOVmzcDLCSinhHJjyDnaqr9ohH80y
	 053hu1NMTTUs++gTUjVTpmEkRpBt7x4g1ysvuTgJZLGyO7h7+PUJWlCZ/KMiD8am+ris2
	 JUQnp56eINPomGPsV8/Baee+z6M8/j85I2GhbC8suHqwdFzgf4lqn/wbj/O+SU6yZsJpv
	 CzVd6yZSJsANuMTCzh9reh/t8tAehik5T/FEIrxTaz73/X45mDTo7YlqGLTZyNmLutw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152113;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=8LFknke7ZLOQvAJoj47YgW2KU6yPaw+lAJOmD9JdWKQ=;
	b=s370XoGd0FLnIdOMGJWNGBT00CaLVw4xi3d2ZMnLgYv6k6eJySmpdEZcCWnaUVYe3qXa
	 rrEvO2tbHd/CI8hIGIYQrZ+NVN8lYmBX90/Ax4pzmHIahhBn5tuR8PlFs7l4OJgdFIWOW
	 t2yG0nkpiG2ErMoTTNbqNAXSXrlhT9UYkAtckUtX9z3to1UZWha7QbTboT13lFJsVOgjy
	 yiqYvMML7Vxemo/wBpIDIdf2zlq6FoJDhyzucC5rcYuY9o0qy5M6y24pbxBj6KA34F9f8
	 mUBnkqwBX2uZFQrU6TJmJNKRSpQDZG5AesBU1FfJOx0L03qE/nT/VgDQnslifIEZWjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IDR+ZqjF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE52B606A31A;
	Tue,  1 Dec 2026 19:08:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IDR+ZqjF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C34F1F000C1;
	Tue,  1 Dec 2026 19:08:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152113;
	bh=8LFknke7ZLOQvAJoj47YgW2KU6yPaw+lAJOmD9JdWKQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IDR+ZqjF9DjCVjeZ/D43oDAXOMbTCNRZbqY0suXMqcMOSKELbdYSlF+ZvF0nD24AJ
	 XZ8gTPP8CcFsP4J32RN846GWiDS6C7PVehIlOYGit/ntThhyaPANfl8m/NuiARoN9M
	 F8vYteW3SzEXJ99vu/2CThvFXF37P9QVfauym7hLaJFzeDfOyMM2s3YPUO+6LtSjSI
	 DO2at5EVXIaOLW3Fnum+9B6mHRzu4bLwcQi3UqbA1DLF1e3SdhCgmTow8hioWAhwTo
	 2lzfY5eNLdi61rt+GvVT3QtujjIWAVwueyExb+P2RXtx85jnhz14MgCN9NsuMzWQlu
	 gJ0SvUxqYUQGQ==
Date: Tue, 1 Dec 2026 13:08:27 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Cc: linux-crypto@vger.kernel.org, Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
	Konrad Dybcio <konradybcio@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: crypto: qcom,inline-crypto-engine:
 Add Glymur support
Message-ID: <179615210663.2794791.9092067283490771606.robh@kernel.org>
References: <20261118-glymur_ufs_ice-v2-0-7ef4556eea15@oss.qualcomm.com>
 <20261118-glymur_ufs_ice-v2-1-7ef4556eea15@oss.qualcomm.com>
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
In-Reply-To: <20261118-glymur_ufs_ice-v2-1-7ef4556eea15@oss.qualcomm.com>


On Wed, 18 Nov 2026 17:08:53 +0800, Wenjia Zhang wrote:
> Document the compatible string for the Inline Crypto Engine (ICE)
> found on the Qualcomm Glymur SoC.
> 
> Signed-off-by: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

