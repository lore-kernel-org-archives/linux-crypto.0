Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798171791;
	b=jtcrhHsvGU1vJ8cBZ6MhnsTa8wxgqvGX99Zurq85ououWgR/C2QIae0YzkvoYyAAD6Gj
	 MMiSBHZto6XfmYk9HTvV1ImP3cz5NdUZYhwH8XbHm9oRr6ljr/EEn/MBlg9v/xD983+O7
	 lq7wEJr16HeI03KgGaxU2C6gaMOTpmD6YFeGlYsZwHullK8rlPepH5zPvOtsX15MFFwYz
	 j5PbjoffzvyC2wyUobVKZaZSGvVGeGLqqlFMXZPXdXqukm7i3t0TLjzV7cIoi+wVF+1sm
	 7DbL0RBGWvoH50FLEIq0dqKKE98zVwIBJbbmYn9xJ/m1Ct38+9UJ/rkHnbBKPSSLuxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798171791;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=nzR/+B1XEvB/hbRba7mIfPT9/D7LZVRINJ3x4yJh/z8=;
	b=SpAEFwkAm8Z990vRm5WGgYjqZOxaTo8tWIk4x6hnRNPhotOjtKxktZ8G9t0kBXN+qnR6
	 +OivRVYA4jy9OUJ5JwLDCisvyTEcR34PXk3TUWP1ZGlImGUCGDV2xWXce0olduUWjw/eS
	 L8KMZpVy7+f3+zDcko52vrrJ60hJC1oexm5pEvLibDt5bzg9wtWoQTS53CX0c7wMUmahp
	 QZJHw2RsdNjtUgsYyQTx8X7wOOQHpZ+pWyHMBcwO8ot7AEMJ6xbTOf32irbGiNk2JR/z8
	 Y22e0kzwpklMvgvjG8tr8Gm4y6Z+7GpVZ1NUlRLq2vyLIHXuBVY7t4Aby5PX04L6DTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=laveeshbansal.com;
	spf=pass smtp.mailfrom=laveeshbansal.com;
	dkim=pass header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=lV2A5ghS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com [165.173.180.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FC0D606A321
	for <linux-crypto@vger.kernel.org>; Fri, 25 Dec 2026 04:09:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FC0D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=lV2A5ghS
ARC-Seal: i=1; a=rsa-sha256; t=1798171741; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=DHJ5Me6cpWppOaxeYoxh74A/i0OQxWQfGikisEoRSQAz/xFtuC9EdidlQWuevxx+56YFjy+izxVHuTk8l9NkD9zvp8v+qiSViR2H64EJSh74FyHpiW2nRKl7Ah6B21pMeBS/uwIZm7PnxXnWFZmteo4kwTtOTKQZPlTDirYmWng=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798171741; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=nzR/+B1XEvB/hbRba7mIfPT9/D7LZVRINJ3x4yJh/z8=; 
	b=btjAJ7QEv1JHaj+ZJZi2yfT+xM6GbI+dFaHEoq6GYfSeZwZ76LBiUF628PLk9cfByH1fBNYFvqk5CjoDu84hPwi0OwuED6K8ORfVy7J2V3vg823KOt0obD5bxmgXn83OApCs49RvhTfr3iDFe5up/EMSZvKu1lnPJQXcN4e1/mQ=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=laveeshbansal.com;
	spf=pass  smtp.mailfrom=laveeshb@laveeshbansal.com;
	dmarc=pass header.from=<laveeshb@laveeshbansal.com>
DKIM-Signature: a=rsa-sha256; b=lV2A5ghS/QR8v/rgJiP6OFzkru7rconW9bMJV/PI3r6H9YrmuxF90//xHVQrZ+MblmyhQkOg+MyFqP5aBxtvfNGq0I3VIpM0ZMcgwIcKcjMUFIHQml+ObXURqb5XXxbH9Ikh1+0v/W0Jtrz80cQKuInkudNWXuCvC+3fVF2hIs8=; c=relaxed/relaxed; s=zoho; d=laveeshbansal.com; v=1; bh=nzR/+B1XEvB/hbRba7mIfPT9/D7LZVRINJ3x4yJh/z8=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798171737378136.57419009316015;
	Thu, 24 Dec 2026 20:08:57 -0800 (PST)
From: Laveesh Bansal <laveeshb@laveeshbansal.com>
To: Eric Biggers <ebiggers@kernel.org>
Cc: linux-crypto@vger.kernel.org,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Ruofan Zhu <zhuzhuzhuzai@gmail.com>,
	Forest Huang <foresthhys@163.com>
Subject: Re: [PATCH 6/6] crypto: skcipher - Remove unused statesize, export, and import support
Date: Thu, 24 Dec 2026 20:08:50 -0800
Message-ID: <20261225040850.29649-6-laveeshb@laveeshbansal.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261223230218.34649-7-ebiggers@kernel.org>
References: <20261223230218.34649-1-ebiggers@kernel.org> <20261223230218.34649-7-ebiggers@kernel.org>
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

On Wed, Dec 23, 2026 at 03:02:18PM -0800, Eric Biggers wrote:
> In practice, this was only ever wired up for ARC4, for which
> crypto_{l,}skcipher support has now been removed.

I checked the remaining skcipher_alg definitions. None of them sets
statesize, export or import. Removing this code makes sense.

Reviewed-by: Laveesh Bansal <laveeshb@laveeshbansal.com>
Tested-by: Laveesh Bansal <laveeshb@laveeshbansal.com> # arm64

Thanks
Laveesh
