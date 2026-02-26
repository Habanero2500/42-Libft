/* ************************************************************************** */
/*                                                                            */
/*                                                        :::      ::::::::   */
/*   ft_strnstr.c                                       :+:      :+:    :+:   */
/*                                                    +:+ +:+         +:+     */
/*   By: jmetayer <jmetayer@student.42.fr>          +#+  +:+       +#+        */
/*                                                +#+#+#+#+#+   +#+           */
/*   Created: 2025/11/11 19:07:33 by jmetayer          #+#    #+#             */
/*   Updated: 2025/11/11 20:12:32 by jmetayer         ###   ########.fr       */
/*                                                                            */
/* ************************************************************************** */

#include "libft.h"

char	*ft_strnstr(const char *big, const char *little, size_t len)
{
	size_t	i;
	size_t	j;

	j = 0;
	i = 0;
	if (!*little)
	{
		return ((char *)big);
	}
	while (j <= len && big[j])
	{
		if (big[j + i] == little[i])
		{
			i = 0;
			while (big[j + i] == little[i] && j + i < len)
			{
				if (little[i + 1] == '\0')
					return ((char *)&big[j]);
				i++;
			}
		}
		j++;
	}
	return (0);
}
