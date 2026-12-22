Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.2.88.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976161;
	b=GCxfGoW78+W1duqBWp0AiZUktOaVWWEDdFF7lb/usQN4GfZGRqbeCpUzEibfNGYpRh4M
	 9eJHQHjzwjxfCABi0lsNIGMrW4dehrEzVXCgHZyROqF/RQFC8HgKPyepaQahhWzeOMzAR
	 rrGECV3TNR3Udt83bVi/fOjP0L8+6YgIMgl8Rbq38C4a3CFDthaE/pUh39Mf2KLGdrKkp
	 /6E5oz97y3mDtUqG07yWNyAp1OHUo3M7HNig4ZjrlBoDOPDK4NBX8s/k7OP7yLVtjur5E
	 ga9GBYyyUA58/HHgK1hgzF9MpcNS5xUwxoPyffow+VyxsemGR5YsKJg/kHcxUjzmckA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976161;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 To:Cc:References:Subject:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=+Ix84KyN4iuLhO7N2+SB3AYqMp3+mvzxPySMtqFmjvw=;
	b=PbbMOc89hkRvH5UfxZXhQR1igdRLNsyh1MeIzWdybhGZxvHpzoYSswMA3WvXhWjYgRwP
	 okFN9Fp62Mle6A9ce4mRtzBKOp/C//O4HIvFjWCaubUOsLIf4GNX7xm/iHwvl2fav7dDp
	 J9gIgoZT6psEsVep5xSgdebfe7oD6wQZMvFYntCWLEDufs4EmS1tZPNU3kuFkINUverJh
	 Q71gfANDhjuVVTX7xYtUbBDJUJ4kKLoyOyvn36v5LxwaiOzr+ZotY5Nb0OSAJhpqjqcna
	 4sLgH/X+7uSadbusmSKNMKBZ8DHKxQbEmYQRh8JmqJSWNmR2jzYif9FMiy0kk/X3ucw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=hnJjjWeC;
	arc=none smtp.remote-ip=34.2.88.16
Received: from sonic.asd.mail.yahoo.com (sonic-euwe9-0017.asd.mail.yahoo.com [34.2.88.16])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86687606A336
	for <linux-crypto@vger.kernel.org>; Tue, 22 Dec 2026 21:49:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86687606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=hnJjjWeC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797976158; bh=+Ix84KyN4iuLhO7N2+SB3AYqMp3+mvzxPySMtqFmjvw=;
 h=Date:To:Cc:References:Subject:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=hnJjjWeCz4ZmV4+Q3iYssSaMNl+1Ie7/rWvthkcdzTLBmw7303PiuS9Zp89KcARX3no6vVBoemT
 U7zUEC7gHGs65gmrsQoKfS/pTbS2H9fbzyNrBP4iaX/Si5RwIoSjsxYJ7uLvdARwLOfF0mWS0xoat
 BLF5Jvnsp01k20IQb2+GKWb/0SOSD/Z1MVBrC/tXbRDYzqY2s6ScrT9aQ1NTG0SAvyWf1Dia4nbzq
 0fzeJh2bxlSeG6G3faBlJJ8iJpRi6IpVr+Xhq1aPnfyyNlklLig0xQ3qKnmQnp0XPMUjPx/7JTVIA
 styepQuMzYt+fAmuH0iOdVLbLLTEE1lvEXDA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797976158; bh=82X+XOxMCi9PSi/duCrToEuzT0c1YJMFc3HZrhY7ERR=;
 h=X-Sonic-MF:Date:To:Subject:From:From:Subject; b=JtSVeJWHtHrJJlOon7Fxcx4oBT2
 /hlp7MBHf/wDSMIppp2wjwQHC4Ym1z2wanOPRg6gVnF3cPV6THkAIzVyU8jmcOz9/tJnqre4KPyLE
 dNL1xn2vGOEQG5NjjufihscisyE2mdh/5SlPlC5UGe9uWfB9qjV+9BRprUqmPlASK5gzarWTyE8A1
 V61AnkY3nw88vd0LqeGdBK32EsFGqMcYftDnP69aXvdb3FYkGss1rzoH6siC9fjSjamlbrIc4Hgib
 4ScsFb6QYaMTeEMINZRcuAmarkJ0GV6aDu53wslMvVxBDbS3g0agI15AEnyKBj6n4y+0Hve958FAH
 qQfr8+A==
X-YMail-OSG: GoxkDFQVM1nVltnzKzKKx4Z3JvqsaceAURS_S_sLTtuQzwBfiod_h8FhSowOLvf
 .45pj1LjmhN.9vy64Fru.aj1ts9QQJJ5qVQ3hwPvUI9D7T0lHsgOTi0hBRUOvipebYhizR4r4j9u
 R7qJgFMw1P.bYhDe_eQjI17Sui2M_Qtj.92k.y0QQLl.UWvfyzytOi68TH4jT1q9bcevL7F2zbhX
 AKPqlD_0gUqX0u8czkHf4NmQKYHYhZMreVLBeyai.TgiZmkMT5bjvwIqWuD7ZCuFtsZws05.w7et
 sUVs1FJtOQYAuwF68J6UF_5Vpyfuj_eNtBJTD2KrxkQHaYtL8fUYdBJMS51SOlBSBJtRVuhVObag
 XIJNZY5jciK61PrAfq7wSY99hXFeFPjqfCU26sC5ZjKJS7NazK2JzfSC.mt.otUDfViSMUSCyS6P
 arSNDMX.PFB6rrHMVGoReYwC4ufmQuFWRPyVKr_kqrbfNH.NK27mesEpxS05XUVeGNLU3_dAzOFX
 MXCwBuU4vyhMrvwV3cUusjMne5NtN8kkVKZq14gxeaWViq2YDoR3J7m5BYdCjBhe7QeSFPMnb9I3
 By_Wn8XFRvxwv.7PF4KkMkQwQJzLEZntwhlkrE.do3Yh3YZDsNyjv9Ue6IJoWKH00WGMbKOmhF3T
 6QpjhOhYtLKYYHYEvNtQwNA_Oc1eNhbWDMmQLBvf9eExUW06PLruMilxBlVj4TMv75B5wbQI.JM7
 wMIeQc6iGdldtd0fVrfevJs3kAyEDqvH2ewulxyBvl.iZNrbxaT2i01uSDJ0xA.gSXlNK.WK2U0p
 yd.fFgojaGdYKhhafdUzL95Qjp6n1stTIRyWj5dzMvL4BXvPONwcS6uZi.ALbhEoT9ZXCn16Qpre
 wiFYvKIcfy91tP1yl_4YGiibx3t_KdwQ2Sn0ZZQXqNpwsubO3xiuNHCDK1cIwQ9TDESGcMCdcfZY
 XpVGy_l1tU76rA_ZHbGnfrlGpobIVNK6LcTLKlWEEO4caHBKmFI7lvtjsrWAAVkfxDWR9m.U1gCl
 SVSaEGWn0GDwgkQcxyVRS6pK2cA4slaiOpLZvCwx_YiaYVlJWTq7ue3wjMl5VNwMlA4L3ipbpb.a
 RBzMqd4_qYYwilB2vagWlPGmIm9cKMArjQpFj5jgI5TkK7w_M.GLI8MUw10QafBUNgX96ao7y5Km
 7kwBSA2SA9T.Hsnjw3eDLg2ZW9kOwtBtH1EMtJBaGbtxE6_DPu9zPcR9oZGO27LE1SmNZyq4V8kY
 HHIwjpMir3jjbiFpdromfDlMRUnGU3wo6xfXWUjbo9reBm0XWedNfJ8SSUxke63dsFyaao.ytDw9
 EIPEAjbzhLPTDbHl8PQ0lfx2g7NdCDkf_0kRFZ8hrHO4hrP.byPqU1yh9R1WrZ4FBSarBwmf8a36
 OomrKZcgM0OWJBfwrzpWmRw_B886JYswkikYIIQFzt.t7ZazxbTNx3DLa3gQKmvwcYwpMOF3H8ln
 mBGRKUtm5LUUCwr2rKdGVGz2L9iaTyF4NBDTe_35WTSumi6PeWdXL6inocEIU6dH3fe414RCuX1l
 c17medbWvD8UOdKi8zWn2YqiU9WiLv8RUrFH94CLzrRrjdNjZSmN6_It_kWcBrLYjB_a69OdwL2t
 4S.fMJNHR3ck.zUqdyjAP4O26gVpIIZGcHu3VHmnictlXoAPXjUjVOx6fDyB1vUNxbF4aAOkoYip
 TjmWDQKIMvb6JBMJ9pjoGtpG1JGRngt7PbAtTGX52p8Ya0RClyKCJhmpw70Qcuv2u4qzQN9M6N8S
 Wjs_CxeNeE7nDdgMr7bR0p1_VN5PHdDi.T71R0QI7XzxHBtKoOeFOATLdPX1zGIB36lNRcbtrSVk
 jguQRvkMvc0DVg8DB3QXTeJO6X9ouEuQy6DIMYf7s86xivvs1Azq6NwETaFipoh7kN.Krd3ka9Bc
 Z4qrRNF6lfkUKqwQnd39Go3dAyZlwso9_7OvjOuNH_iwCwIbNONutX2efK.eFxIF.PwJfMO6DKy0
 -
X-Sonic-MF: <serdeliuk@yahoo.com>
X-Sonic-ID: 5494ab9c-c024-42ce-8cbe-2ee5b9260ab3
Received: from sonic.gate.mail.ne1.yahoo.com by mail-asdoutdeli-p-cin-euwe9-prod-sonicconsumer-svc-102 with HTTP; Tue, 22 Dec 2026 21:49:18 +0000
Received: from dip17.lsn.bf1.yahoo.com ([67.195.177.26])
          by hello (SMTP) with SMTP ID 9e7d101108391f79991e6b9ded6c9ecf;
          Tue, 22 Dec 2026 21:49:16 +0000 (UTC)
Message-ID: <09776596-680b-43e7-a3e3-254993a86717@yahoo.com>
Date: Tue, 22 Dec 2026 22:50:18 +0100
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
To: bartosz.golaszewski@oss.qualcomm.com
Cc: Frank.Li@kernel.org, agross@codeaurora.org, andersson@kernel.org,
 bartosz.golaszewski@linaro.org, brgl@kernel.org, corbet@lwn.net,
 davem@davemloft.net, dmaengine@vger.kernel.org,
 dmitry.baryshkov@oss.qualcomm.com, herbert@gondor.apana.org.au,
 konrad.dybcio@oss.qualcomm.com, konradybcio@kernel.org,
 kuldeep.singh@oss.qualcomm.com, linux-arm-kernel@lists.infradead.org,
 linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, lumag@kernel.org,
 mani@kernel.org, mdalam@qti.qualcomm.com, michal.simek@amd.com,
 mukesh.savaliya@oss.qualcomm.com, neil.armstrong@linaro.org,
 peter.ujfalusi@gmail.com, quic_utiwari@quicinc.com,
 stephan.gerhold@linaro.org, thara.gopinath@gmail.com, vigneshr@ti.com,
 vkoul@kernel.org
References: <20261209-qcom-qce-cmd-descr-v25-0-06fa78ed43f7@oss.qualcomm.com>
Subject: Re: [PATCH v25 00/11] crypto/dmaengine: qce: introduce BAM locking
 and use DMA for register I/O
Content-Language: en-US
From: Alexandru Serdeliuc <serdeliuk@yahoo.com>
In-Reply-To: <20261209-qcom-qce-cmd-descr-v25-0-06fa78ed43f7@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Mailer: WebService/1.1.27227 mail.core.serving.mcws.prd.acl:role.token.mcws.jsmtp.yahoo

Hi Bartosz,

I tested this series on an ASUS Zenbook A14 (UX3407QA), X1P42100.
The base was v7.4-rc6 with the QCE commits from next-20261209, the
v17 core split and Allen's tasklet to BH series v5.

What works:
- qce-core binds the crypto node and sync_state finishes
- the engine reports version 5.7.1
- with qcrypto.do_register_algos=1 all 8 algorithms pass
   CRYPTO_SELFTESTS_FULL
- outputs match the CPU drivers for CBC and SHA-256 up to 4 MB and
   for XTS up to 512 KB, with one contiguous buffer per request

One problem: a single contiguous 1 MB xts-aes-qce request never
completes. The caller stays in crypto_wait_req() in D state and the
machine does not shut down cleanly after that. 512 KB works fine.
CBC and SHA-256 at 1 MB to 4 MB work. I did not test without this
series, so I don't know if it is new.

Tested-by: Alexandru Marc Serdeliuc <serdeliuk@yahoo.com> # ASUS Zenbook 
A14 (UX3407QA)

Thanks,
Marc

