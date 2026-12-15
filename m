Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328606;
	b=L54pdWoeK590PYPd5NUX3w61rUBdKOSBSpo7jWXjFMYx1gNbakm7GW7u7LqheHgQfNiB
	 vM4n9SMuzWsYQTYv0GIA0hyZVB62QrgCxOrakJE89+gaA2wMl7Rhtv7Z6uN6IbqS9BwDP
	 0IlnQcq2XcmgfJPcCNc+4wD4Owl31iF1UNa+BFrmEviIvzs8QdaCUteD5Kfh/pgG245G+
	 v5KguWX1auapRetaDWEi19eVc6E3GptySctorHuCOi2FpsWZVuMmNWs+SRda5kSWyfVTl
	 fgEeXLLmMIxIhnQEHxUciatQQFeLXdr8aVibCAUbhsG3MEYLCR3Oqs6kpXq5Bb4+U8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328606;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=kQvF2rLyPUFewAMU4gtrCQYkQPbNLXOKv17ehHQ+Tkc=;
	b=sQo8MqAd3IREC0AlCzcLVKSEzoevBCv8/FuHCyUHT914KWNVweXD/S0z1VOT3KZ7Fw01
	 Eq3vQJLvayKQZJrxMbmW18x1l46Jc92FPjzBSnpTrypQ7nhciSIjWholD9coI5M3kQMhj
	 472y3rDbFcQnlM7bPavtXyP5nvFk4P1SG2DJjjAl/2467cTU4foKtfJtbOoTWpt72Xvid
	 jcIH+63bG0on52wQ+SxE5Rw2kEw+Fs+VYvUNpnN4jt/YIF2kn1/Ck1pRyMVpxLly3G02d
	 4ZR2u9HNEaOXzdhj22evBzCS+4wxIbFMjRRAQ76eKIbDpT+chZNoMK9xm7smGBOH+PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KiA0Evy+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 580B8606A31D;
	Tue, 15 Dec 2026 09:56:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KiA0Evy+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3977D1F01564;
	Tue, 15 Dec 2026 09:56:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797328605;
	bh=kQvF2rLyPUFewAMU4gtrCQYkQPbNLXOKv17ehHQ+Tkc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=KiA0Evy+JgBeVvfLplOn2asDE6Ez5IXSERjayl/vuY8vG8kQIpFxMXj8LhWjH8IDY
	 QTRXEBC5iS22S4PBvICvXXhnYIhiCRNwIcBA+DEB2GKAVlkNpsAzGNBl0L4m5Rj2pD
	 Qgh213SAnIUFP/vvT7Ypy8lLY5NRLm7nZbai9sj1JLEKO6VkGWtSIy5fX455OpY4/C
	 9oG8MrQo7kxQ+OT7bNIjIQIEayMLjLtM+l/o9BTznkMBpNaSqdWn9FxkqmMLT+5xML
	 VmSq0fcG4iF6Gz8SEkTkx+eBx/Gy7C3yJlgDa6xbqUskGdNhBLnhm4gHsuePUmZsGK
	 QALR32228H3ow==
Message-ID: <1697ba57-cc08-4a1b-b2cf-017cf3ca9639@kernel.org>
Date: Tue, 15 Dec 2026 10:56:36 +0100
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v17 0/2] crypto: qce - Split the crypto driver into core
 and crypto parts
To: Bartosz Golaszewski <brgl@kernel.org>,
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Thara Gopinath <thara.gopinath@gmail.com>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 "David S. Miller" <davem@davemloft.net>,
 Stanimir Varbanov <svarbanov@mm-sol.com>,
 Eneas U de Queiroz <cotequeiroz@gmail.com>,
 Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
 Eric Biggers <ebiggers@kernel.org>,
 Demi Marie Obenour <demiobenour@gmail.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Russell King
 <linux@armlinux.org.uk>, Abel Vesa <abelvesa@kernel.org>,
 Udit Tiwari <udit.tiwari@oss.qualcomm.com>, linux-crypto@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org,
 Pankaj Patil <pankaj.patil@oss.qualcomm.com>,
 Jesse Casco <jesse.casco@gmail.com>
References: <20261209-qce-fix-self-tests-v17-0-7845dd46b078@oss.qualcomm.com>
 <hh4z7dvzfcq6hxqohkooikgwqdq7ows6is3jzxqrottrm5lb6a@hfjuq22ubd5e>
Content-Language: en-US
From: Konrad Dybcio <konradybcio@kernel.org>
In-Reply-To: <hh4z7dvzfcq6hxqohkooikgwqdq7ows6is3jzxqrottrm5lb6a@hfjuq22ubd5e>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/14/26 9:37 AM, Bartosz Golaszewski wrote:
> On Wed, Dec 09, 2026 at 10:48:42AM +0100, Bartosz Golaszewski wrote:
>> Most users don't want to enable the crypto features of the Qualcomm
>> Crypto Engine driver. However, they still want it to scale down the
>> interconnect votes to 0 when unused. Additionally, more features for
>> this IP will be supported in the future (for instance: for secure media
>> playback use-cases) but this functionality will most likely require a
>> new in-kernel API.
>>
>> The best course of action in this case is to split the driver into its
>> core part and sub-modules providing additional functionalities
>> registered with different kernel subsystems.
>>
>> This series contains a single fix followed-up by a commit spanning
>> crypto and soc drivers doing the actual split.
>>
>> Merging strategy: with Acks from the SoC drivers and ARM-SoC, this
>> should go for v7.5 through the crypto tree.
>>
>> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
>> ---
> 
> Bjorn, Konrad, Abel: this has cleared sashiko now. Can I get an Ack for
> the SoC part for Herbert to take it through the crypto tree?

Acked-by: Konrad Dybcio <konradybcio@kernel.org>

Konrad
