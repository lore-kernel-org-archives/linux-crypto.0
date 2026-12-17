Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546680;
	b=jiEHGN06hfJWNT6dXMeVP/qouB9F0APg01bbL5y4AtlHSBUn5rckeE0nNxtcqGweij/A
	 tkpntXldkKl4glME289rsDRwdxrkDx28ePRqPxwfQsJ0CCovKPqp6F0P0AjlxcfuuOPL5
	 64F8L3C8SPpvR9snMcJzlvfhuLmgQAsBe7fVYJ4NcDAdzTNX4AyqYxgR2GpOAG8owXblk
	 K3RtobqWBiYV3lOMrrncuC4rLTlz6E74LOpZa81ZhFmm/lGBy9xl89MiFkUIBd58rr6l4
	 LNVNyrdgGIWWhz27PorOV+pdM7cn5QPOK7T+wjNWH7AClQT4ZY7YbBXsGnMUgkJuuVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546680;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=SwnDepMAaYICx81ST3+lueK0rTHR9xJ6/tpCni0gBNE=;
	b=fY1T+oSetjM71BsfU4G2v25ZK8wSsHTOnZU/AcqnIczcZnEqKEX8YXnBq/6ANiX5CY4w
	 qa+nlJy60uyeyI5ABj8JlZK7ix69vOy1JC5PXFrZWXcHOrQK5m7CJbzetcRialvVxu3s5
	 kdBouyuzMbagVAq5wDL0++Q3HPTg9FO460jfHwnyVPT3Uj/wMe/kMVnpA9ZIf0sMARNdE
	 1ckxnV7olk4iM6gUCvPO3mcQbUBGPx59uNpcBfUreXWrURMJn6ctmjMOV7MmXDt1dDd6T
	 6qqyvg5e7RaIsstbMCa003oJC1zUoXXQ3CrfdDtRude0O0G7QeFNf0syTnV9EDdGWNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MQ24rFRb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCA49606A31D;
	Thu, 17 Dec 2026 22:31:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MQ24rFRb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C20C11F000D9;
	Thu, 17 Dec 2026 22:31:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797546680;
	bh=SwnDepMAaYICx81ST3+lueK0rTHR9xJ6/tpCni0gBNE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MQ24rFRb/oLh/h/vzi7HWdvy2wtOTG4VQvn0ySuGcXVn8f07hwMaXxITj1YVMzQl/
	 25008dqQlPs4Umav4dTP+045MuauOlAKdOuMihE0vgdSra70JMQzbehsvUdnHRdzRE
	 f5ZSBN0eQ4/+gLY/Ghxj4MHY9yflPAfTXQbvS3rnz2Z+F+D8klrgIna6q6x+XspOm1
	 Kv7IUHrzzBezrM8IuHJGXuhihrkblNrPcPRSxRPOwd6+BvGZ6wWZmBTEFsV9joXoDm
	 +u6MZJjGhw4sgPGzKLHqTo/nRHNnTfO8K/Hc1UqGgNt7u075maaoYFn/iaJVxYdVwO
	 mOPw2E3NQtSHQ==
Date: Thu, 17 Dec 2026 22:31:18 +0000
From: Eric Biggers <ebiggers@kernel.org>
To: "Ousherovitch, Alex" <aousherovitch@rambus.com>
Cc: "Krishnamoorthy, Saravanakrishnan" <skrishnamoorthy@rambus.com>,
	"Wittenauer, Joel" <Joel.Wittenauer@cryptography.com>,
	"Nguyen, Thi" <thin@rambus.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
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
Subject: Re: [PATCH v10 0/5] crypto: cmh - add Rambus CryptoManager Hub core
 driver and AES
Message-ID: <20261217223118.GA1493153@google.com>
References: <20261201-cmh-b4-a-v10-v10-0-400aeae79195@rambus.com>
 <20261213002248.GC114276@quark>
 <CO6PR04MB83470DD7BC01B15711EDBEE2D75D2@CO6PR04MB8347.namprd04.prod.outlook.com>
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
In-Reply-To: <CO6PR04MB83470DD7BC01B15711EDBEE2D75D2@CO6PR04MB8347.namprd04.prod.outlook.com>

Hi Alex,

On Thu, Dec 17, 2026 at 09:24:50PM +0000, Ousherovitch, Alex wrote:
> On Sat, Dec 12, 2026 at 04:22:48PM -0800, Eric Biggers wrote:
> > Is there any evidence showing this is actually useful, compared to just
> > using the existing well-tested and supported CPU-based crypto code?
> >
> > In almost every other case, offloading the kernel's symmetric crypto
> > operations via drivers/crypto/ has been shown to not be worthwhile.
> 
> Thank you for the detailed review.
> 
> CMH is a hardware security IP block: its crypto cores implement
> side-channel (DPA) and fault-injection countermeasures that the CPU
> implementations do not provide.  The driver lets in-kernel users run
> their operations on those cores, with that protection.

The only mention of this in your patchset is in the dt-bindings, where
side-channel protection is admitted to not be present in all
configurations.  How are users meant to know which is the case?  Suppose
it's a configuration without side-channel protection; won't users need
to use the CPU's crypto instructions in that case to at least get
timing-attack protection?

Meanwhile, everywhere else in this patchset the benefit of this driver
is claimed to be that it's an "accelerator".  That implies that
performance is the primary motivation.  Yet no benchmarks were given.

Longer term, note also that CPUs will eventually be able to protect from
additional side channels including DPA (e.g., by implementing the RISC-V
High Assurance Cryptography extension).  So I still don't expect that
the possibility of gaining these protections will end up being a reason
to resurrect this obsolete and problematic style of offload in Linux.

> Kernel TLS, IPsec and MACsec accept asynchronous implementations, so
> they can use the driver.

Do people want to use this in those specific use cases, and will they
get a real-world benefit from it?  If the motivation is protection from
DPA in a case where that is in the threat model, will the full stack
actually be protected?

> > Is there any demand for this patchset from actual users, along with
> > benchmarking of it vs. the pre-existing code in a real use case?
> 
> CMH is licensed as a security IP block.  A silicon manufacturer is
> integrating it into an SoC, planned for launch in Q1 2027; we will
> share the details when they are public.

That only says that someone is adding the hardware to their SoC, not
that they want this Linux driver.  So it does not answer my question.

- Eric
