Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798171775;
	b=PzMKvONlcRo2jdH3ujqsg6VyxhVGP69ibKPf4sdCqwr4+v15+UJ9Oifj0Gih6wZpzeRJ
	 sOabojztIfxCdU9XKrIA+hgV7ZpNHu2zDmHD8rS68DlRXXWCfdW5TcRkNTSjojemV9ITF
	 pAx/pUeYDXJvWZYjtv4TCtoeeqUvjs1DXmCe8dpwtjWs98H0qLeAwYa++npLi86j2uXBQ
	 gklJZzUVldJtO7zCnpURfwpcppR1IOfAQVjMr775GBAeXS8wT3AG4qrBOnDA67iMz+cLR
	 3sBV4HdjNRPHaIF3+L7J5va6shGNdn1+2IFFTNI66ZpwnZ0yuF8ypZzmEh7mHtWduaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798171775;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=u3UnCAKwQITqLzT6cD83gKpZQIKNuY+NXcxeqpdY0yo=;
	b=Bezk9FCqVfUHXtb7WGWLg2UPSlo/cz4dlL4xOGjMDPtITuuHmgRdLfHK/7DpS4dSHH2I
	 ncZXTnnY6Vo1EzdAZ6WsiDp46iXBI2MkWz1v0GTmJLCo+mQIVuiAqOudycPOgGeXXj0ak
	 9WxfMxvdZn4tn+YVK7pE/vTJdSno28pKpS/8Fx50lXhc+rZedTS5fQAebxdVnVa1ynqvM
	 14tJlTFmWkhhvFBxDFkloq1/7MoHlXgXenwgEafj5t/lt6xE4c31GmlOBLcmEubYf+znA
	 GNyKI+8x/IWO3Kf//+0i9Zj5PeT58GhMIZMHsUgwWD3D7NRbBu+28jF2PXH1ZF9/DrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=laveeshbansal.com;
	spf=pass smtp.mailfrom=laveeshbansal.com;
	dkim=pass header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=JB1Y2bj9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com [165.173.182.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B294606A31F
	for <linux-crypto@vger.kernel.org>; Fri, 25 Dec 2026 04:09:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B294606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=JB1Y2bj9
ARC-Seal: i=1; a=rsa-sha256; t=1798171739; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=eaZN/pbCrLlb3x7IhtT3o+TwtpAW3ry9c0UDnQS6WdwABZFsoxQ262lDS9yTzvZSoflCYOy14cX0N9xqVy2hpgcElDr3dhuY9hHYjGB7FMm8MDNmcpKIOWYSf2Jc03/826Yz4vl6MufZn4LOsAjclrlQ55VoG+5HOCeKs6nt7G0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798171739; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=u3UnCAKwQITqLzT6cD83gKpZQIKNuY+NXcxeqpdY0yo=; 
	b=km+squ95fnqr27gX4YxU7a07/j4AvyQ0Q1wE6kJR+c2Nybo4f3FjIosG/wnm2k+2muLBfBFxr+xsXb5ouf73jkRnyHDOyHTlUebAW4p8D6N7I89chb2FGNh+20MDxlhcprw8HaoUXtgeOPMgt7k7nBCVdsb6IS0I6N6hfL11rwM=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=laveeshbansal.com;
	spf=pass  smtp.mailfrom=laveeshb@laveeshbansal.com;
	dmarc=pass header.from=<laveeshb@laveeshbansal.com>
DKIM-Signature: a=rsa-sha256; b=JB1Y2bj92XXLtv5CEUSQGlQ9+U2zSBy1MdISowoAi1D9Pdalz8owszo/k0SW3yXbY1FPCE6mnnUgB3QIXxZ/YSEcF88B1M0AVreWBPTsCUkcpN/pkAqXa43LoWF5rGLWXnd0ZP9OiGFvpT83m05m/Mh5mBSqOjVmofQRyoRXlN0=; c=relaxed/relaxed; s=zoho; d=laveeshbansal.com; v=1; bh=u3UnCAKwQITqLzT6cD83gKpZQIKNuY+NXcxeqpdY0yo=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798171736174238.09145565097015;
	Thu, 24 Dec 2026 20:08:56 -0800 (PST)
From: Laveesh Bansal <laveeshb@laveeshbansal.com>
To: Eric Biggers <ebiggers@kernel.org>
Cc: linux-crypto@vger.kernel.org,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Ruofan Zhu <zhuzhuzhuzai@gmail.com>,
	Forest Huang <foresthhys@163.com>
Subject: Re: [PATCH 4/6] crypto: skcipher - Remove dependency on CRYPTO_ECB
Date: Thu, 24 Dec 2026 20:08:48 -0800
Message-ID: <20261225040850.29649-4-laveeshb@laveeshbansal.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261223230218.34649-5-ebiggers@kernel.org>
References: <20261223230218.34649-1-ebiggers@kernel.org> <20261223230218.34649-5-ebiggers@kernel.org>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External

On Wed, Dec 23, 2026 at 03:02:16PM -0800, Eric Biggers wrote:
> With lskcipher removed, the dependency is no longer needed.

A few drivers still rely on this -- sun4i-ss, hisi_sec2, keembay,
octeontx2, sa2ul and aes_s390. They allocate an ecb() fallback but don't
select CRYPTO_ECB.

I checked minimal configs. All six lose CRYPTO_ECB with the series. I
tried aes_s390 that way under QEMU. Its ecb(aes) stopped working:

  aes_s390: Allocating AES fallback algorithm ecb(aes) failed

> +++ b/net/quic/Kconfig
> @@ -12,6 +12,7 @@ menuconfig IP_QUIC
[...]
> +	select CRYPTO_ECB

Can we handle these the same way?

Thanks
Laveesh
