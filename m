Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225267;
	b=k/tjDu9gVSsdYXj5l2VOGh5IvXG1/NZBHNLPuKvNtKs3QuneC73HYZqi/TamcbHkI4dk
	 5cGQsGBSG765RrbVKt6Q4S7GDxfyvYCvygxex3kZUlogeXyjwivkZJCh5IMzogFfczoQn
	 b0KuFYSeKL7g/6tKEH5qQv1p+by2jmB1Mi4jAJ8aa85TKkHOFnIOjEXDdad6SAnq2MZfW
	 WDElXtnaFd3XtkdhcD6yXZCANDeaNHMyeBKZySoos0yjhDI7UGmEBiX/cCtXq9YTVrHJO
	 gsnAgNNtFzAX1qTo/758lNgidaVa5Ye1dHtOttkIv7l6gVAzZ7imR1Uv70iGZwBktvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225267;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=j0AjBjigJoLZKhfSH4ZIKWRHg1I1qYhnVdAoleNCF1w=;
	b=m/8kdeiL5gneS+4P6JPz0fv9iGU3hGLbfBSIEPAHXYTN8BKpa+LuQB3eFDs1V4BNJEAN
	 jom9gbTJBa78BSYRhPNRDANfNpcmKKivJYFzf0a4Kd4Gnzni1Q+RHueB5qEpzslorWVfM
	 e8xMrmH3fFzfNdGN3tP/Hoak4nzr0RRq0VFajjPJXC03yZhUSDdlq9w+F7/PL4tUR+iQ3
	 HeRvRQE2OYsigs0iYUNMiGReQnKXdR0gKCmq91yf4rLj5c7ISpfwIGzmFp1pbypSYak5E
	 RJDJlmafQCGqJZ3AYG6q+icfLZ6qVEeWtMeVuoo+MSZjeXMQjgHJmrph/IR7ZZgR0BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b="SM7BnXn/";
	arc=none smtp.remote-ip=212.227.17.12
Received: from mout.web.de (mout.web.de [212.227.17.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 325DD606A33F
	for <linux-crypto@vger.kernel.org>; Wed,  2 Dec 2026 15:27:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 325DD606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=SM7BnXn/
DKIM2-Signature:  i=1; m=1; t=1796225264;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LWNyeXB0b0B2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:aM6fWUWEUqRIGltC+vYczHR8S9p4
   /T0vYziEfnayP5juSaFhbMkYFryxfzIOb38x5+s7kja+WgpIZ3vfq6jE6PEKJLmxS+r4b3g6nyg
   2jnZWmTX0VewXrnq/Pv5dP3Vd3AJJePUZuPFBoDm1ZxPq7gXEr7Z1uI9bbluCQ4yljFlOfp4pwB
   ONZQpzGzoHkuW3dnQyR0YjodVuAAuLqZpbdDQSPBQx/xIBgVQnO2Fd7NCAafC5SjfzinvumxjsO
   QSCgGRzIIjmbQJfj2IDIOgAsanEnawjlb3h6Q9L5VLkpNYvteOr+capJ0K6G5NVqx8y26m4aPFD
   e17Zq1jq1CYWuA==;
Message-Instance:  m=1;
 h=sha256:
   c3p2vPO71fg3JVHgNzFPrKOBWczXSjxUKI4epYbRt/k=:
   MSq5FkXYLY/HZM9HHSqGrbzFtLtQNPqsBtPcJUyvIvg=,
  sha512:
   Va5gPDkkLf6k7lm+wTX3UvKBKbAvr9Mk99xr2fnmnUe5fB7qpaAEW1hhIZRd3y1B24iKCDA35x2W3d4XvBDlpw==:
   t8O50bumnojCNBb6GWSdoV/73kwznBKe/yOpCwWrHziNN/2CMiI87VDgJTSxM+WWrKEZ0JCC6vu53lB5i/wtXQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1796225184; x=1796829984; i=markus.elfring@web.de;
	bh=j0AjBjigJoLZKhfSH4ZIKWRHg1I1qYhnVdAoleNCF1w=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=SM7BnXn/P3iWkf8fPDTw/agpwq4ZJO3TaFTWMsi3HhhHENuYLCUlyve+E+7szcE/
	 mCFAELU/SsrTtFqXPy9gNYIO/Wb1Uejr59yqMZatAAaMy5uX1UFut0zFEI5qfEHLR
	 mL1twQ553vx4gxwa/YJaHRBC95w8ZLxocLtrqf13knLqJ6HV64B/cFZmrHGnBBuel
	 NFBB1YSkgFQYIRhPLx2hmdZRuWkBOZNsjZdMBKM9XkYVB+JFzKhTofW1tOljUHeoL
	 H8mHiJ6PyEMsWYhrtFt5bKTNAtO36azRosJdXPMQl+NYeK9uYbvgQKjx3/UuijRwn
	 jMOi/PfuOLI2g4R8tw==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb105
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1MOm0r-1xq9RY3hiZ-00ULPe; Wed, 02
 Dec 2026 16:26:24 +0100
Message-ID: <6bc81d48-8995-4dba-8521-f7d783f26d4a@web.de>
Date: Wed, 2 Dec 2026 16:26:18 +0100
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
To: Jose Nieto <jnieto.alaber@gmail.com>, linux-crypto@vger.kernel.org,
 linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org, Corentin Labbe <clabbe@baylibre.com>,
 "David S. Miller" <davem@davemloft.net>,
 Herbert Xu <herbert@gondor.apana.org.au>
Cc: LKML <linux-kernel@vger.kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Rob Herring <robh@kernel.org>
References: <20261202101036.116145-15-jnieto.alaber@gmail.com>
Subject: Re: [PATCH v15 35/35] crypto: amlogic: keep the bus clock enabled
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261202101036.116145-15-jnieto.alaber@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:msW982crjeo+aCt64j5VBLGJonqZCoicdEnoU/bJZ7+Z9h8GVaj
 x8PPlHhCr9nIgASDDbOn3ImkYlwe4o1zs+lq71RwcX1hAcS5l+IIunX53ylsog7aNzgsgFH
 4DRncv8b2r1mLi44gCH13OGUL2WDEBr9LOsckuD2CVsSBapCuIk0lG3SlTU7LC8Zntn5uh6
 UGVqLKgfuF8H9AG6ed+bA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:gr+EJAFB+98=;Kh8CrpT9eqb6kkyYWaTPLs9C+aM
 8lfb/6t4PplqaS7QN4Kc17kodjM0BsZMTzbL4fGNZ0LmbEoBH8myK9KYywuubA6eNbRtuZXxr
 s5JmdmwdBHpMdGn6BcxHsw1yGsH9lD4eRbED8xiCbRbo5YCTiteyDnZ4DB/ID6gmd7yRNkRNz
 1h6ytx11iVXxagiUikW8FGPthPsZH/7XlqJwN63QNtNvari7+5Ja79BcXZRISvETBIItl8D66
 4bMT3XznP0pwqkC7NclRRLX5dEsP49z2RqqGsMOLyz3gynj+33N36R288qDmadw9g1tty52fN
 xumj8v6qaD+GTvtnnPK69j1kd6QyBCXzRKfKkJz3uxYQXzd3nDurbWC/FSWYx1h2uoxNj2rAM
 BclkDYjhrRK5gB/0WxSdor9UvxzYXWgpU/o4/snFuCP91BSxrTsK769AKgs65tMcoiwmmGnzq
 CnuW/UIQL93PGhGI2JkEH1Lu3YCay3C9nk3chofGQg8gFohxrV7ih8g61RXMfY5lbOBk7rUcD
 LUQfGNI87ahYj5qqP2OkYa9ym8RWw+rAemQqWopCHn9OVoJw5fg5j2Ozkzg9ythzrJznFYwoD
 mi9yqFqUQXFBQtVnX+5qSGdqqr1lZ+YFsfWD42KXiG37nIUufn/Potc0RoiinnQOPOGeSPB+3
 758TRvhUVRl7OMzBzLsemUe3Fu1ISeI7cMWdyYozGRH+eEAwYZ9x0fTxCz8KuE4ilGvBnIaUT
 3QIuFjjBJH3zWBunxYw9BmFy1fWlfyKc7wuC5/Awgv6cVdhrBEiLAbkjIDgZMdi5l6FFjb0E4
 RgSUIA5NbfohyfvIcp5KN+ZFBwE7lyPCon/fiItho4SkJdtLj86Gaj/CuPBxONzLDsBpXL9Vs
 qmcBocKXJ0mfkPNzxl6Fj3J+i1CrmeOdNamLxb9GhHtXRSzr+9XUKfAzbKFq4UJcmpM/y8g2L
 i6VE15j9zkjkCJekN+q2fs6yan/t5FPAWrwXXXng0izUAKEerPZHKWmlfUaPG9VMlTq11A2w0
 kbcwmFhwRY3imU0S/3G01AQg1/Fa0L8qtUxsSrkSOpkd5nUuKK5BO9wMud5xL3ACSe2SzLNq1
 MZUpVCNQLyj3G8kuxwmMkt1d754ce3TFd+vLbxDtJ49gtzbsokp/uJVQX8V8wkrlYwjyYQBrD
 gtrkkrLI094uDzhfdpcNeWtau8IefsIwGmyEcdq42Wrt6QLeW+FIwmfhkD7+ArssUmGQIUsN2
 3Wyn6MBRmxhUms91cV/jbcFrRroqGoeeMkLapav5sU2O2E5+nxljjs7FyQiHU8NYK7R+zvt5I
 L3KaAZ5N1RJEK0VWjEVSVssrhPg2FCVSchKbHrE0asA2lcY4Qk6Gw6G4Igr+CiOkr1ho6o1Uq
 5HRApFemKU27vzsWIYv+ytL6JGA68WrE3ZZOZxJC60GGeDO2xLejBnjHi9NtxhMM6684Cvrzp
 y/B1b6IAFHgtj6RznJKXmWy8qTBTOVWIHjUuY0MUsGy97A/YWL91m5Zg87MTn4M5cbBpWWmQr
 3fMbcAXlt0BnKxv3sUpCLPbkokvYKjefotEnepkERbKtnXgwqItof20kkQDwylGOeXkBz/+p7
 ic9kQlqBvI+RC0lyrN4VDfW9x60xMoVzQtXi7O3gHzoDZhC1X2U9Jx0hMPw2j5+I6p1+ACYXj
 AYVjW7xQdIe3E0q/vsIPa28XbRan+yAQTYM5XnIUSOntLUaTtxsnIOnK4P6CNV4pkjZ/JtA8B
 sqnJ4ZCJUT2Idjt3SBdfDVFlDcVRH0MBLweJhSCu1Fu2GhfhmvrRjxAHx341JeU9BI+8KdqIa
 KuTEe4DqLi0R0ySH6mkFUG1uH1P3R3niaqo1UJ7ycVuixhQWORQhcgJKGwjSejjSSVGrLBTbR
 qNYT2wUQ/nWzdkbiQo4tHYiTPjpo6yB98fINLyAbFpuj+S1lApAntYdq8APBI48eT1ecLvcZS
 5vuURO5K2vk+5z8Yqku6N1siYmvyiMUhZ91/8WXiullnN+ys8Sd7X1yA0NHS/echbZIvg1nUB
 h9K1IVkgp/tygpx3Ugrx7RLVp0wflui5DAu6QGDNdKle2dTsEF28SoAYXIuUtPll+qaDDXz1i
 mZh8U0id7V7LzwA+zeyPBY6CC/FcvGo58LG7P0WT10D/6UD91BY+tm+oZwnPqMxcxozBLrty3
 nDwm9XXI7lJXWfZdM35IeT8WMNQuERiOwJgavJAGsjWaYL13q4rQJkGI92sMd7r1hLL+s8619
 0/gFf7wj9lBRy6dUOusWcGHQle/zmy2bkie7BqfpvJXJXwJx0N3qqVQjn0C20KTJD3/Q6PutI
 QnQ+4Ju6SAqa3GUySnwsC/5vqciAFon00bVlNZ/iEQCxWVQ5pY//P4mMvA8uIhxH+hqJW3Z4F
 j1X30eCATIbZLvTWc/IbYy+eCKgokvkBoy+TtQnWFlp6mbwg4BwjEqrDyiirZRU97MAGnNK+F
 WbOiM0ujjMdgA+DiPb+SICkKJsluckXvfQb6QMzmqdLGLVuk+xBv/S2XXVOM6j0LuW5BzRA24
 MMJhJqyJNmztg3gSNHH+hQjMyduYr0DL8V0ZG5/8aPVebcOjY9gBUnLk/jhAXbzSN4bVCzkx1
 0Sdn4L8Ta5YRn/C6JWWK70n2ITM0/chZyP0euyplN+Vc8jR6sFo7rhXwScdeguwgh4iCb8Wkf
 6cJPKS4KmxEKEuwo7tb+z3XO4yrmUKsBS9GJFH/xy2aKQgsXFFy3aNWfU1tvfG+3OSrpCU2Ux
 Coq8HaaeaSd49Vpkn4yPagGj/Y9Nglva9y4XKHb8LP4ZYayPvEHsiv/YiuqQ35ZZ8y9K6dzqS
 ScM/Wwv+wXW5odHJT3medgr5cotUe8ZBI1ZuXhPIsYUZLNZv3z5ji4hBwT9rDXzRN1cu7gBB0
 3CuvnWdjVOYprFiva5lnhHeu2gkT0+22J+TBNiEkNQM5M4i99Czg6XFwBO+mGvns9YP3ufnGI
 FDbMu0iu68wibqGGxbGSWDPXczi0Z7YDkVZNPBVGMlK6xq4OMzM0WxO28sM2ZeE9vsucuEYxf
 39iuuTGOFjXDmzvOTHlBJkZu24TQ2+x/G8iIaeXfCmXhqa5dP3pX69/WLUEuPnMyYSaR3dLHU
 A/l9AlkQ1DJvtdXQ2pGCzxwoGtuvp+6S/t1Mh4hnHqm4IIyMcmWmCGK5cUHqFgcQ6MB8O8mEh
 Ah/0NT2/CHKgetX4+yiXu0Ex7257eU24FMmGUc99ZGmkrCCuLKCGwnvM4AORi5AqRl7nn8Equ
 NmIbQ8eEk/kz+J3xtOR0ki88x5YRIXvGxIj5ECVdaa+nLPunjr5Pf22Yh0JnKRvpfC16/4C0l
 amj1YYE6ZlMdJgwCUmLnjCi49fU41CzwHTRUSeimeCMqUCb9bv8DUJVzTUQvB7LPqS43mz4U8
 PyPh5lId3d2eLEa3K0qxTFDISud/Cz2ZitzRyLE7bG8sYunHp1PjwTEnKuQTcXvNpPUFgMMup
 NZarN15LZOV110G+bDu7IA22buhShsmUA0uhGq6/h1/N70ezq+vUYYNDgSiMRF7BDgmyAMjFx
 pIVADC8oLA6XXkz1xiC7JSPqxC5lxD0ITz8TAMDzCkWxDe2XCWKMZOos0OQdloK/+cnBUaptq
 SIGVHaIHaDWJNHP+GXoIoN48yzEiRHeESX+PxI45521jhGHyRLb6eCg0SOIspilK1NiP7+YZm
 PG5cDjEyfnS6NtJLzsPUPXg40pi3DwPWz8Oxp6Irw1kJd5ohkdx8G9TpLR0LflpX27PrB1x+3
 y9hzoUiFUs6Q0xP8kJ4+uj0tyjGOsH+BhKHYimaIC2dTMhVosoq+w88+hL4JxpT8FXAydtj2P
 BsZK5yrRMsnIbfVivCC04tUkR5TeY7eNgQs6KV8nurd+0Kdcjb8XqdfI9fYiKluu8OnURwhx3
 9AO5ftC7cMIBqIW/6b7rsUQ2bTJypUR2TPfpRX98qCSrPY+g2PElTtJNJ3s8rFsBZ+RdWLTKY
 qGkkAu68C0bz7N3StvudgotBOqYMmTpujeFEbhwsJIs/TpTvF5e+wDk614EnqYembVmj0fm3s
 d+/fpRJTq5tXfP9Px12s4Ak26WzHB8Fq8MgoZRvcL87x9ffwMdlM4X14+QzgoLE4hDdqlszFh
 PM1zxq0tMfQ+soyLNdw0YAAlcV54mvhROB09fOr16ClpSQlfxx8LGpO3RHNrFtnKFxkMxZ/Sc
 VTM7rWZhTIiqH5M0l9BNPfRHCWp8cUNNYX6j+/f34BRMMIa8Als08Cp7VzztSBsJ2/GHrWmgT
 hbh7fHtzPWBETbWfmARNahI8gsg0dXks402SkV1b9M0rVc/m06GpEDrqtHi9v1G1xMn6PrFbX
 HzSQwt3tuhkPLLypPw+HgJinX8vWibRKnEWJwfIu2rDUUsZbaHWKa69aWzm6+l90YaFubf0Ca
 QuTaq1SMqcWbygeAKatZLRY9ks88+730XWPa7DtGGIKljgDqj0NKTRiM5gWjZ7BzuRGphDGRD
 ihfG3hle9EsGZE+uawDXGDDq7gVwSz94UWJPhGFZBn1wofxS9BbjYV0YvIVMiVlkdszj6epcC
 lcUz12qDVXkEPiR97ptNuzCmnuX3idQCjwbuYUi1rU5dYIYLnd7JRPxEdKRboTL0l/FUScC/y
 BssVM52QiIGQmWlavulPssVCOuc/Sq0+v1Shg3NtsBiQsu+MPcHvFzNMmw25Q0PdlZb2Y+6JN
 ECSEzQ6xd7/L052uIVfFOyighEDeZg1e1msliMIkHI6NgbM7qffytFCEPTYaviqSYofzXDVlJ
 NRl43I2JhssNMidN8f269qL2L1wsOnajpH02PSUYCNDuv6hLRgF4lHGntm1tRV5WahhQLiBCJ
 BcDSMV6mwlfiRISQFcFbstyq+QIr62w3oiVobAwGwUo0QjlfYibZhAn5JJQVu91Qk203Que1f
 0L07SfhwcyHsYssJ0E5nWhxMhCJm2KP5vWSTjj3uwBx1SlQ2+/k16CPzhXY9PDsBswtsSeRGu
 mwJaURW8bjXwyia2+MLlVq/dW3gy8AHEmHNMCIE2LmMHePYf9TYKw9b2hkmeDqK+q28c4Oy1U
 dMhlv/LYgUcuEsMo0R6F6RRHqxZf7DA1sXJZzX43CQ3MrtaqRXfoUuXItseVZj56/kFqDlSGO
 qxrFaZqXpmeM5hIwKzjAnvA6nsv8PWZNOY561b9nbERJytwOLi5agsNd1jTx7i+z6PgI9zie+
 sKOEUyFfHRQJaqBSMydxPik6HNCaz9kFJb5SycJShWxXy13QeeeRUMq2ei0HcR5b1wBD6Y7Ve
 8u0vCMzH3EUlU3ce8p25tIS25pOV/+WOfFqTIFTwY2iVej63tDN5xsX3z5pvaian0Qlmfm6pB
 rMy/AGZknPuhLXeRbiVgVsPxN9q+5joQoEMGxP1L2V9NNhG3QR1vZXkKOlzQI6zBiNDpJlRPP
 G5jEQfKvjj86P9id3O8ocqLzFx3y1g0SmnzwSjbd3fkEgwDTNM1Rlt3+xGxQmCSpAoji5g0Q6
 Dv4Ff0XyNh86JC99jpG1Wz5fucC8PqGCelduOAjyw/Kj0OgxZl1a0dvCodnod+pxEDBOzg0tV
 qN6refxmft2Iy7eD913DyVhEfbPkvG2doWbH68OPEdSxCRO773tUi/yXCOfJQsEVWnh1OLyYH
 klPWC+bd9x9PvZRLD9vGF3qpqEnO1qfkUUCM2NGB3XnP6+GiYuAM8dLMwCXgZpPKljaC9klBB
 egUmGz3E7JSXIzs1qgJzFfUlFZ4JYbeAlgJY8mqsNF23JG1s6H7O83zejCLcUhpL6MY/4IidB
 9EHf6YxvoCpThhKKHSliMqNGgSxVXHrmmtz50fdZmXJfYzyrgxxsxz6YmZzfcbMX9WSQKljKp
 I7VIR7d6dkEpTbnBPb1qLnEKdOIEePvyTiEEqvH72ta6bxjkwN40EgIPv+/jsATUwfzBdk0DK
 aEVRe6S26CrbhFxaDcH4yLtvzngVjvGlDjNkU4iT9rCDLQbacWF4UrAyseNY6exfllL6RSEkV
 HbTXGzSeMAt6BdVD0bH2KszNAdhEt31rCDCpT+pYtv4PTbe9Ilu8/vnxmq6sy9stf/6tILXhT
 mGd0GcoVNX66hQ4guJWdq6tZXLw5m53/dAC/a+PA6o4JzQtDQPqvdFb1ar02WlY35XyKtl7eb
 yYCYhg9T3FETpAEkjbYpmLhQLeuz1P0gv2N6oS/EW6oFf6MxJBPEW2w4kwTTbWbcXTy1jhqlL
 AVBWFNWVG+ccJZOy6g4O1b92RgQr92l2J0IYIaVg/ryn2BCOrZdw8Zp+3V0Y77EEaG3RSTeG8
 QR66IqbWPraDrmGCNytP4BpQNFMizhv3VEC5+Om5rzGMvMSwPG0R/C0hk2kCkIULTfaWjUeQs
 mvBfUTjYcrbbvw4qi3D0M9f7O4FOFHrkkJFA2baabVBrythVsbABTw+IkUddhdyBrRlIgU9Bx
 +GsvsggLIDHhxGNjhMaOpM/cTJzQVb3IWvEZz38nLOVQTixaB2KnmF3Jf7/5derKSyL8HHT2j
 OTjkxaooCmT+/NDOcGBj6F8f5zCTPNvlu7GqOEFTyBDAX7vGhujTItUXr9ABI53gQNnc6wJDi
 d1UQon8kXXJGDzThpmCjHZbrXR3ztCh3kzuiEM9nXwgKnmiEdcn77sPLE4cCQXNeJTgNo4N26
 DLtfyQsfosK3XCkMqTdRHB2hSUuan+45j7aqwEE4KUMOUAbfNpFScN63/dRAlvwbBOftenbwb
 xU+5mj1ZVMz/U/tz2DRid6NY6LOFtZHkCiVYc/+zQ0Tn66FYTCwr4+hZHCV2b268ra9GeQnx5
 SaAj9HdJfS0iaeRDPqtlUnusjlbb33iPvCfjUSbSGoD2xg1txiTPQ306BEaDrj51ynTL0wxKX
 1S7SP0ftmohm71D0tui52LkqplKhI/N/BbC3VXh0Q0QRlaVClk4dknNe/CMAr+lsuTqhC64mZ
 w7JWMzO01MsG3oP3uab8YXg9oAqq0cu1h1mofk3c+MFDhWxNjv89X8Qyoeo8P4c7jKa49rvqP
 tVzX7dUbybJWUkbDRH75bOC79sjTd0f07K72uEmQ8DzWz8nMfnhjkXrnG7ORy6yt3kRLtoKXo
 NjDuNhVs4/lj5/Ukr084zshUIHli6HEmtmrbFLVOouDCUNIrs/L

=E2=80=A6
> +++ b/drivers/crypto/amlogic/amlogic-gxl.h
=E2=80=A6
> @@ -113,6 +116,7 @@ struct meson_pdata {
>   */
>  struct meson_dev {
>  	void __iomem *base;
> +	struct clk *busclk;
>  	struct device *dev;
>  	const struct meson_pdata *pdata;
>  	struct meson_flow *chanlist;

Is it still required to store the clock pointer within the data structure?
https://elixir.bootlin.com/linux/v7.4-rc2/source/drivers/crypto/amlogic/am=
logic-gxl.h#L82-L102


=E2=80=A6
> +++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
=E2=80=A6
> @@ -236,6 +237,13 @@ static int meson_crypto_probe(struct platform_devic=
e *pdev)
>  	if (IS_ERR(mc->base))
>  		return PTR_ERR(mc->base);
> =20
> +	mc->busclk =3D devm_clk_get_enabled(&pdev->dev, NULL);
> +	if (IS_ERR(mc->busclk)) {
> +		err =3D PTR_ERR(mc->busclk);
> +		dev_err(&pdev->dev, "Cannot get/enable core clock err=3D%d\n", err);
> +		return err;
> +	}
> +
>  	err =3D meson_allocate_chanlist(mc);
=E2=80=A6

Would a local variable become sufficient after the proposed source code tr=
ansformation?
https://elixir.bootlin.com/linux/v7.4-rc2/source/drivers/crypto/amlogic/am=
logic-gxl-core.c#L246-L251

Regards,
Markus
