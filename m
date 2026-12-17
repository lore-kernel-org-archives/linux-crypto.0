Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509149;
	b=2/YhT2D9CqYbBnNdBzY4XwGi/PDlAqA8okGRcO+mVU+CGgt6LgTa5+aTjwBci7EGPjpa
	 AK2BFcLil+gu3jhVtH/W+4JM+LjigULHoNRrzl8lRs2txWXQQ3Bl2pxf3Ii4HZ0EE9C0V
	 BNLp4/wYAOt5mhyrdjZq45MKZEL1wuNcF5Pi79bqtmdRQRrNUrhk0pn9VnC8jR2JED9fL
	 5wm/t1e6Tn+KX4MuSAO2DyiF80v1exfAjmlpIS2eJV0ReHwp1OqcKqyeKb8/eg9ft1qjq
	 OkSb81q8Alr4NiO6N3En7ypbBm24rs9U1GT06Y/lvHV4i6ipC1DFOIbw7ZNYzrI3WAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509149;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=N6WywLP9Q6gync57PzKR8Ef+K2snJgxfzspYuc+9fCQ=;
	b=gT+k/W2ckQ5oO0X9hUQzIq+7R69n2d2Kb/YeIKXxUlrOhrvAwcdJPwTpsvzUl42vqJIe
	 tnlf63qHMyiKx0vUNa9AT4e7y17XCNfyjQDLjkL2MqwCeRFz7ID7PkwBKpLLuVDninSAx
	 8Idq0ZxvOynZchvDUQ4e4YQyIgPVwqMsQYkAsGNwhjTeW7D3TYcKBSDjIyVmmEnHkU031
	 DAAlXbDV4/Pg/KvSEabc+kpHoLeQr9Zd/NCSVZb3llITf3OQBhtpViuMxuD6TyT8PdHPr
	 Pv5dp6EsFHbWnEyXlufcAxcQQYvOcU2dAnCIgIDm5lQJn1XKp5W5/TTGwB/+KV2SotQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=PSU9VIrn;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19D5F606A31D;
	Thu, 17 Dec 2026 12:05:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19D5F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=PSU9VIrn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=N6WywLP9Q6gync57PzKR8Ef+K2snJgxfzspYuc+9fCQ=; 
	b=PSU9VIrnYE2R+C1fvm48GA1OCxXCIOrBuRMy2/dk0sS2Y+BM6KLBF0pJZrP4qBaxOKbYLZsolw1
	YkMHd/1C3HCSN8UUYdRaRAcWXdrOQYiRfoRDUPhs+MC40QSb3zG/+lwbdYAidg3llFfx22y1xgBYE
	XnOdWR7D0scvbUBxGM5tSp7bIntgWSM2orkTQWeteNDsoCvnTgw5s5bPoRlTLEZlMteKMVBG+/QnN
	eD7HVVGUcCrF1a9Ca6SW/daJqLt6A+MhJNyR46ey/qAInDzM8G27RBZ+AesEPThZD13hwC7v4FWLi
	NkhVfKR8dQ5Amr7kO77gK5gGbmBkfOqGnnSw==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xeAEz-0000000AJrm-0OYS;
	Thu, 17 Dec 2026 20:05:46 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Thu, 17 Dec 2026 20:05:45 +0800
Date: Thu, 17 Dec 2026 20:05:45 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Tycho Andersen <tycho@kernel.org>
Cc: Ashish Kalra <ashish.kalra@amd.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	"David S. Miller" <davem@davemloft.net>,
	Naveen N Rao <naveen.rao@amd.com>, linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v1] crypto: ccp - Add firmware hints for Turin
Message-ID: <ayPQGYldv3yC8nsL@gondor.apana.org.au>
References: <20261207180428.1790508-1-tycho@kernel.org>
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
In-Reply-To: <20261207180428.1790508-1-tycho@kernel.org>

On Mon, Dec 07, 2026 at 11:04:28AM -0700, Tycho Andersen wrote:
> From: "Tycho Andersen (AMD)" <tycho@kernel.org>
> 
> Turin has two relevant model ranges 00-0Fh and 10-1Fh. Add
> MODULE_FIRMWARE() for both ranges so that it is included in the
> initramfs.
> 
> The driver already requests firmware for these names in
> sev_get_firmware(), but that only works if the firmware is actually
> included in the initramfs (or if ccp is probed later).
> 
> Signed-off-by: Tycho Andersen (AMD) <tycho@kernel.org>
> ---
>  drivers/crypto/ccp/sev-dev.c | 2 ++
>  1 file changed, 2 insertions(+)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
