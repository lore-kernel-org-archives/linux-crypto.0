Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673600;
	b=Of7yxX1fv4X+lQ4Mzv2xSNYaTN5mqtZGCOVmTW7WUFT61bIzVCSIp9bAwzUehj1WFZqw
	 5vgxJdF9VfHRGGwErvZZrBgmZ3qvAlLIMXBhItIn8CTJHz5PDMXWJFGz/13n/TT1TRWfi
	 RFxp0/rDVPD8Cc0NgaxvERtbq84+6r1U2hyZg+bn4iDQoDI9+4JYp+OVSblaFEuXPfO8h
	 rKGbQWzEYuuIOG5Fv/hbGcmS3UG0YBiG3rfy8kks0IvBlaTp0vHd2tvt9Ru25+m7b17iC
	 zAkf/eY8RWWwEI5dX+yu4qi0IRjvi+M4txUuianuW0LccGJBxgcGRjtYJDx9qE6R4Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673600;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=bB5G+wmZ2g6T6v4Jxv062+feP+hcbBE9CfGzx9ynjvA=;
	b=CR/K1IU4Kyov/gLGs+0FQOA/J2NDZt5Vtju9cJJDLfzS9N3WiJr6jFfREhg65zLgIs6k
	 ZopioZXvXu1B4+Rbx4kdjv+9QtV1XxyLDhRAFarmlRb+5EK8M3+bSTMe6Z5/RM22wttj3
	 NjPb0fzAPBHRIouXTK5oQGJAGdn+JcC7TwA0K/pUjubZgqeBIqT+aBLIxj2U6FSpTS+nm
	 3gulHiPqBFBisH0GOFwtVpEjBJDCaiWj5N7I8hOJij6qZH1LtHg0+nV6HGfrmDj9o5Qc2
	 mn+sMrTnOGNTNaNnlUVwTr0SQwb2meHfyFGkKqPGT+Xx7VwAb9JH68nVlmm4Nav5OKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fCRGFI5s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E757E606A31C;
	Mon,  7 Dec 2026 19:59:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fCRGFI5s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2C0D1F00A11;
	Mon,  7 Dec 2026 19:59:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796673599;
	bh=bB5G+wmZ2g6T6v4Jxv062+feP+hcbBE9CfGzx9ynjvA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fCRGFI5scUtgUFQ6OM4snFtS4lrYiJwFHui23nim5SVI/k15EZYPsZQos0T/onw5t
	 w7+CytfTHsibs237OwwJVC9RAHelzzXUtY+fe+02qaHyhnShepUffV2YfrR2D3cP3T
	 1TnowSIz8IbqJej/cDt8rVJHExAtBw6ErlpYiEeUCc514xc6IYLIy+0nsoH6+NZkS1
	 LgGjgAg4UeT6Be6QU/s4Q1j7pyX7IZiTHDX22gAt/8jbJL444s9V8LXZBZHQHXcRQt
	 GwdMJNSEv8PAPy7PYakK0aVnf53mKTJaGR8z+G/J4gMrd4W9Xowu7QY+1rakBkg8Ep
	 jz5a4++B61H+g==
Date: Mon, 7 Dec 2026 19:59:57 +0000
From: Eric Biggers <ebiggers@kernel.org>
To: Gu Bowen <gubowen5@huawei.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	David Howells <dhowells@redhat.com>, Lukas Wunner <lukas@wunner.de>,
	Ignat Korchagin <ignat@linux.win>, linux-crypto@vger.kernel.org,
	keyrings@vger.kernel.org, Stefan Berger <stefanb@linux.ibm.com>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	Tianjia Zhang <tianjia.zhang@linux.alibaba.com>,
	linux-kernel@vger.kernel.org, Lu Jialin <lujialin4@huawei.com>
Subject: Re: [PATCH RFC 0/3] Resurrect SM2 on the crypto_sig API
Message-ID: <20261207195957.GB1010416@google.com>
References: <20261207085825.2864756-1-gubowen5@huawei.com>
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
In-Reply-To: <20261207085825.2864756-1-gubowen5@huawei.com>

On Mon, Dec 07, 2026 at 04:58:21PM +0800, Gu Bowen wrote:
> this series resurrects SM2

With everyone else currently rushing to migrate away from 256-bit
elliptic curve cryptography due to the upcoming cryptanalytic results,
this is an awkward time to be adding a new 256-bit elliptic curve
algorithm!  It seems that SM2 is likely to be affected just like the
others.

That's in addition to the usual issues with adding redundant
country-specific algorithms.  Implementing ECC algorithms correctly is
notoriously very difficult (and indeed, this patchset seems to have a
lot of bugs).  It's a huge burden on the kernel community to have to
maintain this stuff.

So my vote is a strong no.

- Eric
