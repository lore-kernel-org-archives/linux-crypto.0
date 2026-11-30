Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796006646;
	b=uC0dNhXRcscrX1dXNaMUv9DiPTFPqyEvvf4NDTGTDwMahXr9ac+aa9W805uDi1/k4k6U
	 wQ0zpnmx3Vp1li0SlaHc6ACivV/hZIjRS3Ltbbh6M6SyiUri4Q55vbWx65P0cXg+w7//4
	 id14APH6kFqNirUyIeAXFS8l2TXodf/pBOdHKxShor1CcpomUSBMwfVbT2/Eg1YvjTd+q
	 LayzHufrftj/yg9tJ69O1noCx1MaGkUPujff+lu+aCVj6yqwegtn5dMXJo0gu3UTNzN1A
	 ItKEgK3NIGZ/H+p0eznFZIwpsJTNwh0YWpEYRFk6MK1MLPodVKwRy2lnh9m3e6olSDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796006646;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=LOx+0vgwEFCvIuP5/yYIajcSteif7NaqxHTKOo/nTuQ=;
	b=XO4TOAnt+Fp7z+T8IVxEAws4RRLOY2617K+oChpcfLKgisgA7qXfpVQJAVn/rVDUf7hq
	 O1ZGMmVWkpijo0ArA4sXfjq9jrV6sofEs82gJqXkQBWhqZUQUyTmyot8AdShDyb7EFtwV
	 jsQAPjeIC6mriLOIMdccWUBMQmssdUXhmvI/ste5pL4pmk/eoodmZhAOJOD188+hc/fP+
	 j92sAqVikuvjw9IzYau97PzncmUF72Zr8Oy7hFCGXm0wvGiKxHgecxoQpEuYhfgIECXJv
	 0Pqd1i9kJauvFfadMGjEXhyLkff5S3TQOEv3heagjlaRJosJ4eGS64PKoXf4h0f1yeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=EaeROHUa;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 932D9606A31C;
	Mon, 30 Nov 2026 02:44:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 932D9606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=EaeROHUa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=LOx+0vgwEFCvIuP5/yYIajcSteif7NaqxHTKOo/nTuQ=; 
	b=EaeROHUa/kLb1hV0rZQFLrOxUGlXKSftz3EQz0VTM23RA5KITcGnEVslcSaBgBl9hghzrJhbAYD
	JEqt9pERPExybBqVZi6q+MAcyLvcDuKI/U+jtbQV+1t9WiabxkPTOshkp5egZ2g+nrhDjI8ttKGgI
	Tf7gENJ+i1OR+dR94eiO7FibP5X/1SnKsf8IG0WEpVSK60tQBx/Si7HWWMvFFebwPACAjzANzw8Lc
	q2mEdjezD5iApvzyeOZTJWlB8xh3FSlN0tJ3lQkjjJS9d2S7cWh8prNfZRh3OMBiVb4czFSQT8j81
	Vj9v7U/juY512TzcQS1oY3gqBeJB7cY5xLvQ==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xXrMl-00000003Lvk-2fIR;
	Mon, 30 Nov 2026 10:43:44 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Mon, 30 Nov 2026 10:43:43 +0800
Date: Mon, 30 Nov 2026 10:43:43 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: "Ousherovitch, Alex" <aousherovitch@rambus.com>
Cc: "Krishnamoorthy, Saravanakrishnan" <skrishnamoorthy@rambus.com>,
	"Wittenauer, Joel" <Joel.Wittenauer@cryptography.com>,
	"Nguyen, Thi" <thin@rambus.com>,
	"David S. Miller" <davem@davemloft.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	"linux-crypto@vger.kernel.org" <linux-crypto@vger.kernel.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>
Subject: Re: [PATCH v9 4/5] crypto: cmh - add AES skcipher/aead/cmac
Message-ID: <awzi30gxE5kL2fB1@gondor.apana.org.au>
References: <20261118-cmh-b4-a-v9-v9-0-70385613fd50@rambus.com>
 <20261118-cmh-b4-a-v9-v9-4-70385613fd50@rambus.com>
 <awkHPjWDibjxrb7F@gondor.apana.org.au>
 <CO6PR04MB8347789202CBBBA316F00661D7412@CO6PR04MB8347.namprd04.prod.outlook.com>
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
In-Reply-To: <CO6PR04MB8347789202CBBBA316F00661D7412@CO6PR04MB8347.namprd04.prod.outlook.com>

On Fri, Nov 27, 2026 at 09:45:22PM +0000, Ousherovitch, Alex wrote:
> 
> Will do in v10.  cmac(aes) is NO_FALLBACK and allocates its own
> fallback, so it will use HASH_REQUEST_ON_STACK on that tfm, as will
> cmac(sm4) and xcbc(sm4) in a later series; the hashes and HMAC there
> will use HASH_FBREQ_ON_STACK.

Can you please drop the no-fallback algorithms for now.  Let's
get the basic stuff working first and then figure out what to do
with these ones later.

Thanks,
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
